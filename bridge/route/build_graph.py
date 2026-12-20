#!/usr/bin/env python3
"""Build the bridge's routing data from an OpenStreetMap extract.

    venv/bin/python -I bridge/route/build_graph.py victoria.osm.pbf -o build/route/route.bin

Stage 1 (this file's read_graph): the drivable network down to tertiary roads
(motorway, trunk, primary, secondary, tertiary and their links), one-way
streets, speed limits and names. Graph nodes are junctions (and dead ends);
chains between them become edges with length, travel time, name and the
bearings at both ends (for turn instructions). Only the largest connected
part is kept. Stage 2 (ch.py) contracts it into a contraction hierarchy and
writes the flash image (format: route_format.md).

Data (c) OpenStreetMap contributors, ODbL.
"""
import math
import sys
from collections import defaultdict

import osmium

CLASS = {"motorway": 0, "motorway_link": 0, "trunk": 0, "trunk_link": 0, "primary": 1, "primary_link": 1,
         "secondary": 2, "secondary_link": 2, "tertiary": 2, "tertiary_link": 2}
# default speeds, km/h, when there is no maxspeed (rural / urban decided by nothing: keep it simple)
SPEED = {"motorway": 100, "motorway_link": 60, "trunk": 90, "trunk_link": 50, "primary": 70, "primary_link": 40,
         "secondary": 60, "secondary_link": 40, "tertiary": 55, "tertiary_link": 35}
ONEWAY_DEFAULT = {"motorway", "motorway_link", "trunk_link"}   # OSM practice; roundabouts below


def speed_of(tags, hw):
    v = tags.get("maxspeed", "")
    try:
        s = float(v.split()[0])
        if "mph" in v:
            s *= 1.609
        if 5 <= s <= 130:
            return s * 0.9           # drive a little under the limit on average
    except (ValueError, IndexError):
        pass
    return SPEED[hw] * 0.9


def oneway_of(tags, hw):
    o = tags.get("oneway", "")
    if o in ("yes", "true", "1"):
        return 1
    if o == "-1":
        return -1
    if o in ("no", "false", "0"):
        return 0
    if tags.get("junction") in ("roundabout", "circular") or hw in ONEWAY_DEFAULT:
        return 1
    return 0


def name_of(tags):
    n = tags.get("name") or tags.get("ref") or ""
    return n.strip()


class Reader(osmium.SimpleHandler):
    def __init__(self):
        super().__init__()
        self.ways = []          # (node ids, coords, minutes per metre stuff...)

    def way(self, w):
        hw = w.tags.get("highway")
        if hw not in CLASS or w.tags.get("area") == "yes":
            return
        if w.tags.get("access") in ("private", "no") or w.tags.get("motor_vehicle") in ("private", "no"):
            return
        ids, pts = [], []
        for n in w.nodes:
            if n.location.valid():
                ids.append(n.ref)
                pts.append((n.location.lat, n.location.lon))
        if len(ids) < 2:
            return
        ow = oneway_of(w.tags, hw)
        if ow == -1:
            ids.reverse(); pts.reverse(); ow = 1
        rb = w.tags.get("junction") in ("roundabout", "circular")
        cls = 3 if hw.endswith("_link") else CLASS[hw]       # 3: a ramp / link road
        self.ways.append((ids, pts, speed_of(w.tags, hw), ow, name_of(w.tags), cls, rb))


def dist_m(a, b):
    k = math.cos(math.radians((a[0] + b[0]) / 2))
    return math.hypot((b[0] - a[0]) * 110540, (b[1] - a[1]) * 111320 * k)


def bearing(a, b):
    k = math.cos(math.radians(a[0]))
    return math.degrees(math.atan2((b[1] - a[1]) * k, b[0] - a[0])) % 360


def read_graph(pbf):
    r = Reader()
    r.apply_file(pbf, locations=True, idx="flex_mem")
    print("%d drivable ways" % len(r.ways), file=sys.stderr)
    use = defaultdict(int)
    for ids, *_ in r.ways:
        for i, n in enumerate(ids):
            use[n] += 2 if i in (0, len(ids) - 1) else 1
    junction = {n for n, k in use.items() if k >= 2}
    # edges between junctions: (u, v, metres, seconds, oneway, name, class, bearing out of u, bearing into v, shape)
    edges = []
    coord = {}
    for ids, pts, kmh, ow, name, cls, rb in r.ways:
        start = 0
        for i in range(1, len(ids)):
            if ids[i] in junction:
                seg = pts[start:i + 1]
                m = sum(dist_m(seg[j], seg[j + 1]) for j in range(len(seg) - 1))
                if m > 0.5 and ids[start] != ids[i]:
                    edges.append([ids[start], ids[i], m, m / (kmh / 3.6), ow, name, cls,
                                  bearing(seg[0], seg[min(1, len(seg) - 1)]),
                                  bearing(seg[max(0, len(seg) - 2)], seg[-1]), seg, rb])
                coord[ids[start]] = pts[start]
                coord[ids[i]] = pts[i]
                start = i
    print("%d junctions, %d edges before joining" % (len(coord), len(edges)), file=sys.stderr)
    edges = join_chains(edges)
    keep = largest_component(edges)
    edges = [e for e in edges if e[0] in keep]
    nodes = {n: coord[n] for n in keep}
    print("%d nodes, %d edges after joining, largest part" % (len(nodes), len(edges)), file=sys.stderr)
    return nodes, edges


def join_chains(edges):
    """Merge u-x-v where x joins exactly two edges of the same name, class and
    direction: x is no junction a driver sees."""
    at = defaultdict(list)
    for i, e in enumerate(edges):
        at[e[0]].append(i)
        at[e[1]].append(i)
    dead = [False] * len(edges)
    for x, lst in at.items():
        live = [i for i in lst if not dead[i]]
        if len(live) != 2:
            continue
        a, b = (edges[i] for i in live)
        if a[5] != b[5] or a[6] != b[6] or a[4] != b[4]:
            continue
        # orient: a ends at x, b starts at x
        if a[1] != x and b[1] == x:
            a, b = b, a
            live = live[::-1]
        if a[1] != x:
            if a[4]:
                continue
            a = reverse_edge(a)
        if b[0] != x:
            if b[4]:
                continue
            b = reverse_edge(b)
        if a[0] == b[1]:
            continue                 # would make a loop
        if a[10] != b[10]:
            continue
        merged = [a[0], b[1], a[2] + b[2], a[3] + b[3], a[4], a[5], a[6], a[7], b[8], a[9] + b[9][1:], a[10]]
        ia, ib = live
        edges[ia] = merged
        dead[ib] = True
        for n in (b[1],):            # b's far end now points to ia
            at[n] = [ia if i == ib else i for i in at[n]]
        at[x] = []
    return [e for i, e in enumerate(edges) if not dead[i]]


def reverse_edge(e):
    return [e[1], e[0], e[2], e[3], e[4], e[5], e[6], (e[8] + 180) % 360, (e[7] + 180) % 360, e[9][::-1], e[10]]


def largest_component(edges):
    adj = defaultdict(list)
    for e in edges:
        adj[e[0]].append(e[1])
        adj[e[1]].append(e[0])
    seen, best = set(), set()
    for s in adj:
        if s in seen:
            continue
        comp, stack = {s}, [s]
        seen.add(s)
        while stack:
            u = stack.pop()
            for v in adj[u]:
                if v not in seen:
                    seen.add(v); comp.add(v); stack.append(v)
        if len(comp) > len(best):
            best = comp
    return best


if __name__ == "__main__":
    nodes, edges = read_graph(sys.argv[1])
    names = {e[5] for e in edges}
    print("%d street names" % len(names), file=sys.stderr)
