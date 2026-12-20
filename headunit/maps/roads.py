#!/usr/bin/env python3
"""Build the NAV page's road map from an OpenStreetMap extract.

    venv/bin/python headunit/maps/roads.py Melbourne.osm.pbf -o build/maps/roads.as

Needs pyosmium (pip install osmium), so run it with a venv that has it; the
UI build only reads the generated ActionScript (build/maps/roads.as).

Roads are kept in three layers, each cut into square tiles:

  layer  roads                                   tile     simplified to   shown at
  A      motorway, trunk, primary (+ links)      0.08 deg   15 m          every scale
  B      secondary, tertiary (+ links)           0.04 deg   10 m          <= 50 m/px
  C      residential, unclassified, living st.   0.02 deg   10 m          <= 10 m/px

Tiles are packed into chunk strings under 60 KB (AS2 strings in a push are
limited to 64 KB), found by binary search on each chunk's first tile key. Each road in it is a class character ("0" motorway/trunk, "1" primary,
"2" secondary/tertiary, "3" minor), then its points as polyline-encoded
numbers (Google's encoding: 5-bit groups + 63), each a delta from the point
before (the first from the tile's south-west corner, a road's first from the
last road's end), in units of 2e-5 degree
(R_UNIT, about 2 m). The movie decodes a tile while drawing it.

Map data (c) OpenStreetMap contributors, ODbL: the NAV page shows that line.
"""
import argparse
import math
import sys
import zlib
from collections import defaultdict
from pathlib import Path

import osmium

LAYERS = {   # name: (tile size in degrees, simplify tolerance in metres)
    "A": (0.08, 15.0),
    "B": (0.04, 10.0),
    "C": (0.02, 10.0),
}
CLASS = {    # highway=* -> (layer, class character)
    "motorway": ("A", "0"), "motorway_link": ("A", "0"), "trunk": ("A", "0"), "trunk_link": ("A", "0"),
    "primary": ("A", "1"), "primary_link": ("A", "1"),
    "secondary": ("B", "2"), "secondary_link": ("B", "2"), "tertiary": ("B", "2"), "tertiary_link": ("B", "2"),
    "residential": ("C", "3"), "unclassified": ("C", "3"), "living_street": ("C", "3"), "road": ("C", "3"),
}
Q = 5e4            # units per degree: 2e-5 deg, about 2 m (under a pixel at 5 m/px)
MAX_TILE = 60000   # bytes per tile string


PLACE_RANK = {"city": 0, "town": 1, "suburb": 2, "village": 3, "hamlet": 4, "locality": 5}


class Ways(osmium.SimpleHandler):
    def __init__(self):
        super().__init__()
        self.ways = []   # (layer, cls, [(lat, lon)...])
        self.places = []   # (rank, NAME, lat, lon): the PLACES search

    def node(self, n):
        kind = n.tags.get("place")
        name = n.tags.get("name")
        if kind in PLACE_RANK and name and n.location.valid():
            self.places.append((PLACE_RANK[kind], name, n.location.lat, n.location.lon))

    def way(self, w):
        hw = w.tags.get("highway")
        if hw not in CLASS or w.tags.get("area") == "yes":
            return
        try:
            pts = [(n.location.lat, n.location.lon) for n in w.nodes]
        except osmium.InvalidLocationError:
            pts = [(n.location.lat, n.location.lon) for n in w.nodes if n.location.valid()]
        if len(pts) >= 2:
            layer, cls = CLASS[hw]
            self.ways.append((layer, cls, pts))


def simplify(pts, tol_m):
    """Douglas-Peucker in a local metric projection."""
    if len(pts) < 3:
        return pts
    k = math.cos(math.radians(pts[0][0]))
    xy = [(p[1] * 111320 * k, p[0] * 110540) for p in pts]
    keep = [False] * len(pts)
    keep[0] = keep[-1] = True
    stack = [(0, len(pts) - 1)]
    while stack:
        a, b = stack.pop()
        ax, ay = xy[a]
        bx, by = xy[b]
        dx, dy = bx - ax, by - ay
        L = math.hypot(dx, dy) or 1e-9
        best, bi = 0.0, -1
        for i in range(a + 1, b):
            d = abs((xy[i][0] - ax) * dy - (xy[i][1] - ay) * dx) / L
            if d > best:
                best, bi = d, i
        if best > tol_m:
            keep[bi] = True
            stack += [(a, bi), (bi, b)]
    return [p for p, kp in zip(pts, keep) if kp]


def clip_to_tiles(pts, size):
    """Split a polyline into pieces per tile (a segment crossing a border goes in both)."""
    pieces = defaultdict(list)
    cur_key, cur = None, []
    for i, (la, lo) in enumerate(pts):
        key = (math.floor(la / size), math.floor(lo / size))
        if key != cur_key:
            if cur:
                cur.append((la, lo))          # end the piece one point into the next tile
                pieces[cur_key].append(cur)
            cur = [pts[i - 1]] if i > 0 else []
            cur_key = key
        cur.append((la, lo))
    if len(cur) >= 2:
        pieces[cur_key].append(cur)
    return pieces


def enc_num(v, out):
    v = ~(v << 1) if v < 0 else v << 1
    while v >= 0x20:
        out.append(chr((0x20 | (v & 0x1F)) + 63))
        v >>= 5
    out.append(chr(v + 63))


def encode_tile(key, size, roads):
    oy, ox = key[0] * size, key[1] * size
    out = []
    py = px = 0                     # every point is a delta from the one before, across roads
    for cls, pts in roads:
        out.append(cls)
        first = True
        for la, lo in pts:
            y = round((la - oy) * Q)
            x = round((lo - ox) * Q)
            if not first and y == py and x == px:
                continue
            enc_num(y - py, out); enc_num(x - px, out)
            py, px = y, x
            first = False
    return "".join(out)


def chain(ways):
    """Join roads of one class that meet end to end into longer lines (OSM splits a
    road wherever a tag changes): fewer starts to store. ways: lists of points."""
    ends = defaultdict(list)
    for i, w in enumerate(ways):
        ends[w[0]].append(i)
        ends[w[-1]].append(i)
    used = [False] * len(ways)
    out = []
    for i in range(len(ways)):
        if used[i]:
            continue
        used[i] = True
        line = list(ways[i])
        for direction in (0, 1):
            while True:
                tip = line[-1]
                nxt = next((j for j in ends[tip] if not used[j]), None)
                if nxt is None:
                    break
                used[nxt] = True
                w = ways[nxt]
                line += (w if w[0] == tip else w[::-1])[1:]
            line.reverse()
        out.append(line)
    return out


def morton(y, x):
    """Order roads in a tile by where they start, so each start is near the last end."""
    v = 0
    for b in range(16):
        v |= ((x >> b) & 1) << (2 * b) | ((y >> b) & 1) << (2 * b + 1)
    return v


def as_string(s):
    return '"' + s.replace("\\", "\\\\") + '"'


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("pbf")
    ap.add_argument("-o", "--out", required=True)
    ap.add_argument("--bbox", default="-38.45,144.30,-37.40,145.70", help="south,west,north,east")
    a = ap.parse_args()
    s, w, n, e = map(float, a.bbox.split(","))

    h = Ways()
    h.apply_file(a.pbf, locations=True, idx="flex_mem")
    print("%d roads read" % len(h.ways), file=sys.stderr)

    by_class = defaultdict(list)
    for layer, cls, pts in h.ways:
        if any(s <= la <= n and w <= lo <= e for la, lo in pts):
            by_class[(layer, cls)].append(pts)
    tiles = {L: defaultdict(list) for L in LAYERS}
    for (layer, cls), ways in by_class.items():
        lines_ = chain(ways)
        print("class %s: %d roads joined into %d lines" % (cls, len(ways), len(lines_)), file=sys.stderr)
        size, tol = LAYERS[layer]
        for pts in lines_:
            for key, parts in clip_to_tiles(simplify(pts, tol), size).items():
                for p in parts:
                    tiles[layer][key].append((cls, p))

    # Tiles are packed in order of key (iy * 100000 + ix) into chunks under MAX_TILE
    # bytes: "key:data key:data ...". R_FIRST[L] lists each chunk's first key, so the
    # movie finds a tile's chunk by binary search (41-roads.as). Far fewer strings and
    # statements than a tile each: a smaller movie that starts faster.
    lines = ["// generated by headunit/maps/roads.py from OpenStreetMap data, (c) OpenStreetMap contributors (ODbL)",
             "var R_TILE = {%s};" % ", ".join("%s: %g" % (L, LAYERS[L][0]) for L in LAYERS),
             "var R_UNIT = %g;" % (1 / Q),
             "var R_DATA = {A: [], B: [], C: []};",
             "var R_FIRST = {A: [], B: [], C: []};"]
    total = 0
    for L in LAYERS:
        size = LAYERS[L][0]
        biggest = 0
        chunks, firsts, cur, cur_len, cur_first = [], [], [], 0, None
        for key in sorted(tiles[L]):
            oy, ox = key[0] * size, key[1] * size
            # major roads last (on top), then by where they start
            roads = sorted(tiles[L][key], key=lambda r: (-int(r[0]), morton(int((r[1][0][0] - oy) * Q) & 0xFFFF,
                                                                            int((r[1][0][1] - ox) * Q) & 0xFFFF)))
            t = encode_tile(key, size, roads)
            k = key[0] * 100000 + key[1]
            piece = "%d:%s" % (k, t)
            if len(piece) > MAX_TILE:
                sys.exit("layer %s tile %s is %d bytes: make the tiles smaller" % (L, key, len(t)))
            biggest = max(biggest, len(t))
            total += len(t)
            if cur and cur_len + 1 + len(piece) > MAX_TILE:
                chunks.append(" ".join(cur)); firsts.append(cur_first)
                cur, cur_len = [], 0
            if not cur:
                cur_first = k
            cur.append(piece)
            cur_len += len(piece) + 1
        if cur:
            chunks.append(" ".join(cur)); firsts.append(cur_first)
        lines.append("R_FIRST.%s = [%s];" % (L, ", ".join(str(f) for f in firsts)))
        for i, c in enumerate(chunks):
            lines.append("R_DATA.%s[%d] = %s;" % (L, i, as_string(c)))
        print("layer %s: %d tiles in %d chunks, biggest tile %d bytes" % (L, len(tiles[L]), len(chunks), biggest),
              file=sys.stderr)
    print("total %d bytes of road data" % total, file=sys.stderr)

    # places: "NAME|lat|lng" joined by ";", in strings under MAX_TILE; bigger places
    # first so they lead the search results; one entry per name (the biggest kind)
    seen, entries = set(), []
    for rank, name, la, lo in sorted(h.places, key=lambda p: (p[0], p[1].upper())):
        name = "".join(ch for ch in name.upper() if ch not in "|;\\\"").strip()
        if not name or name in seen or not (s <= la <= n and w <= lo <= e):
            continue
        seen.add(name)
        entries.append("%s|%.5f|%.5f" % (name, la, lo))
    chunks, cur = [], ""
    for e_ in entries:
        if cur and len(cur) + len(e_) + 1 > MAX_TILE:
            chunks.append(cur); cur = ""
        cur = e_ if not cur else cur + ";" + e_
    if cur:
        chunks.append(cur)
    lines.append("var R_PLACES = [%s];" % ", ".join(as_string(c) for c in chunks))
    # the bridge's router reads the same list (bridge/route/ch.py): a place is sent to
    # it as its index, so both must agree; R_PLACES_VER / the bridge's echo check it
    tsv = "\n".join(entries) + "\n"
    ver = zlib.crc32(tsv.encode()) & 0xFFFF
    lines.append("var R_PLACES_VER = %d;" % ver)
    Path(a.out).with_name("places.txt").write_text(tsv)
    print("%d places" % len(entries), file=sys.stderr)
    Path(a.out).parent.mkdir(parents=True, exist_ok=True)
    Path(a.out).write_text("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()
