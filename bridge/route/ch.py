#!/usr/bin/env python3
"""Contraction hierarchy over the graph from build_graph.py, and the flash image.

    venv/bin/python -I bridge/route/ch.py victoria.osm.pbf -o build/route/route.bin [--check 200]

Nodes are contracted cheapest first (edge difference + contracted neighbours),
adding a shortcut u->v past x unless a witness path no longer than it exists
(a bounded Dijkstra). A query then only searches upwards from both ends:
a few hundred to a few thousand nodes for a trip across the state.

--check N compares N random trips against plain Dijkstra on the original graph.
The image format is in route_format.md (written by write_image below).
"""
import argparse
import heapq
import math
import random
import struct
import sys
import time
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build_graph import read_graph, dist_m  # noqa: E402

WITNESS_SETTLE = int(__import__("os").environ.get("CH_SETTLE", 1500))
PRIO_ED = int(__import__("os").environ.get("CH_ED", 2))   # 2: ~11% fewer shortcuts than 1 (Victoria)
PRIO_DN = int(__import__("os").environ.get("CH_DN", 1))
UNIT_S = 2            # weights in 2-second units (15 bits: up to 18 h)
CELL = 5000           # grid cell, 1e-5 degree (0.05 deg)


def build_arcs(nodes, edges):
    """Directed arcs u->v: (seconds, edge index); parallel arcs keep the fastest."""
    ids = {n: i for i, n in enumerate(nodes)}
    out = [dict() for _ in ids]
    for k, e in enumerate(edges):
        u, v = ids[e[0]], ids[e[1]]
        w = max(1, int(round(e[3] / UNIT_S)))
        for a, b in ((u, v), (v, u)) if not e[4] else ((u, v),):
            if b not in out[a] or w < out[a][b][0]:
                out[a][b] = (w, ("e", k, a == u))     # edge k, forwards along it?
    return ids, out


def contract(n, out):
    """Returns rank[] and the shortcut arcs. out[u][v] = (w, ref) where ref is
    ("e", edge, forward) or ("s", mid)."""
    inn = [dict() for _ in range(n)]
    for u in range(n):
        for v, wr in out[u].items():
            inn[v][u] = wr
    done = [False] * n
    deleted_nb = [0] * n
    rank = [0] * n

    def witness(u, x, limit, targets):
        dist = {u: 0}
        pq = [(0, u)]
        settled = 0
        left = set(targets)
        while pq and left and settled < WITNESS_SETTLE:
            d, a = heapq.heappop(pq)
            if d > dist.get(a, 1 << 60) or d > limit:
                continue
            settled += 1
            left.discard(a)
            for b, (w, _) in out[a].items():
                if b == x or done[b]:
                    continue
                nd = d + w
                if nd < dist.get(b, 1 << 60):
                    dist[b] = nd
                    heapq.heappush(pq, (nd, b))
        return dist

    def shortcuts_for(x):
        res = []
        ins = [(u, w) for u, (w, _) in inn[x].items() if not done[u]]
        outs = [(v, w) for v, (w, _) in out[x].items() if not done[v]]
        for u, wu in ins:
            targets = [v for v, _ in outs if v != u]
            if not targets:
                continue
            limit = wu + max(w for _, w in outs)
            dist = witness(u, x, limit, targets)
            for v, wv in outs:
                if v == u:
                    continue
                if dist.get(v, 1 << 60) > wu + wv:
                    res.append((u, v, wu + wv))
        return res, len(ins) + len(outs)

    def priority(x):
        sc, deg = shortcuts_for(x)
        return PRIO_ED * len(sc) - deg + PRIO_DN * deleted_nb[x], sc

    pq = []
    for x in range(n):
        heapq.heappush(pq, (priority(x)[0], x))
    order = 0
    added = 0
    t0 = time.time()
    while pq:
        p, x = heapq.heappop(pq)
        if done[x]:
            continue
        p2, sc = priority(x)
        if pq and p2 > pq[0][0]:
            heapq.heappush(pq, (p2, x))
            continue
        for u, v, w in sc:
            if v not in out[u] or w < out[u][v][0]:
                out[u][v] = (w, ("s", x))
                inn[v][u] = (w, ("s", x))
                added += 1
        done[x] = True
        rank[x] = order
        order += 1
        for y in list(out[x]) + list(inn[x]):
            deleted_nb[y] += 1
        if order % 10000 == 0:
            print("  contracted %d / %d, %d shortcuts, %.0f s" % (order, n, added, time.time() - t0), file=sys.stderr)
    print("%d shortcuts" % added, file=sys.stderr)
    return rank


def ch_query(s, t, up_f, up_b):
    """up_f[u]: [(v, w)] arcs u->v with rank v > rank u; up_b[u]: arcs v->u with rank v > rank u."""
    best = 1 << 60
    df, db = {s: 0}, {t: 0}
    for dist, up, start in ((df, up_f, s), (db, up_b, t)):
        pq = [(0, start)]
        while pq:
            d, a = heapq.heappop(pq)
            if d > dist[a]:
                continue
            for b, w in up[a]:
                nd = d + w
                if nd < dist.get(b, 1 << 60):
                    dist[b] = nd
                    heapq.heappush(pq, (nd, b))
    for x, d in df.items():
        if x in db:
            best = min(best, d + db[x])
    return best, len(df) + len(db)


def dijkstra(s, t, out0):
    dist = {s: 0}
    pq = [(0, s)]
    while pq:
        d, a = heapq.heappop(pq)
        if a == t:
            return d
        if d > dist[a]:
            continue
        for b, (w, _) in out0[a].items():
            nd = d + w
            if nd < dist.get(b, 1 << 60):
                dist[b] = nd
                heapq.heappush(pq, (nd, b))
    return 1 << 60


def write_image(path, nodes, node_list, ids, edges, out, rank, places, places_ver):
    """See route_format.md."""
    n = len(node_list)
    pos = [(int(round(nodes[node_list[i]][0] * 1e5)), int(round(nodes[node_list[i]][1] * 1e5))) for i in range(n)]
    lat0 = min(p[0] for p in pos) // CELL * CELL
    lon0 = min(p[1] for p in pos) // CELL * CELL
    gh = (max(p[0] for p in pos) - lat0) // CELL + 1
    gw = (max(p[1] for p in pos) - lon0) // CELL + 1
    cell = [((p[0] - lat0) // CELL) * gw + (p[1] - lon0) // CELL for p in pos]
    order = sorted(range(n), key=lambda i: cell[i])
    new = [0] * n
    for k, i in enumerate(order):
        new[i] = k
    cell_first = [0] * (gw * gh + 1)
    for i in order:
        cell_first[cell[i] + 1] += 1
    for c in range(gw * gh):
        cell_first[c + 1] += cell_first[c]

    # records at the lower-ranked end of each arc; fwd = arc low->high, bwd = high->low
    recs = defaultdict(dict)      # low -> {(high, w, ref): flags}
    for u in range(n):
        for v, (w, ref) in out[u].items():
            low, high, flag = (u, v, 1) if rank[v] > rank[u] else (v, u, 2)
            if ref[0] == "e":
                k, fwd_along = ref[1], ref[2]
                # does the edge run from low to high?
                from_low = fwd_along if low == u else not fwd_along
                key = (high, w, "e", k, from_low)
            else:
                key = (high, w, "s", ref[1], 0)
            recs[low][key] = recs[low].get(key, 0) | flag
    node_first, rec_bytes = [0], bytearray()
    nrec = 0
    for k in range(n):
        i = order[k]
        for (high, w, typ, ref, from_low), flags in sorted(recs[i].items(), key=lambda kv: rank[kv[0][0]]):
            if w >= 1 << 15:
                sys.exit("arc weight %d too big" % w)
            v = (new[high] | (flags & 1) << 17 | (flags >> 1 & 1) << 18 | (typ == "s") << 19 | int(from_low) << 20
                 | (new[ref] if typ == "s" else ref) << 21 | w << 38)
            rec_bytes += v.to_bytes(7, "little")
            nrec += 1
        node_first.append(nrec)

    names = sorted({e[5] for e in edges})
    name_id = {nm: i for i, nm in enumerate(names)}
    if len(names) >= 1 << 13:
        sys.exit("%d names: the edge record has 13 bits" % len(names))
    edge_bytes = bytearray()
    for e in edges:
        flags = e[6] | (4 if e[10] else 0)
        a_, b_ = nodes[e[0]], nodes[e[1]]
        straight = max(1.0, dist_m(a_, b_))
        stretch = min(255, max(0, int(round(e[2] / straight * 64)) - 64))   # length = straight * (64 + s) / 64
        edge_bytes += struct.pack("<HBBB", name_id[e[5]] | flags << 13, int(e[7] * 256 / 360) & 255,
                                  int(e[8] * 256 / 360) & 255, stretch)
    name_off, name_txt = [0], bytearray()
    for nm in names:
        name_txt += nm.encode("utf-8")
        name_off.append(len(name_txt))
    place_bytes = b"".join(struct.pack("<ii", int(round(la * 1e5)), int(round(lo * 1e5))) for la, lo in places)

    sections = [
        struct.pack("<%dI" % len(cell_first), *cell_first),
        b"".join(x.to_bytes(3, "little") for x in node_first),
        b"".join(struct.pack("<HH", pos[i][0] - lat0 - (cell[i] // gw) * CELL, pos[i][1] - lon0 - (cell[i] % gw) * CELL)
                 for i in order),
        bytes(rec_bytes), bytes(edge_bytes),
        struct.pack("<%dI" % len(name_off), *name_off), bytes(name_txt) + b"\0" * (-len(name_txt) % 4),
        place_bytes,
    ]
    HDR = 96
    offs, at = [], HDR
    for sec in sections:
        offs.append(at)
        at += len(sec) + (-len(sec) % 4)
    hdr = struct.pack("<4sIIIIIIIiiIII8I", b"SRT1", 1, places_ver, n, nrec, len(edges), len(names), len(places),
                      lat0, lon0, CELL, gw, gh, *offs)
    hdr += b"\0" * (HDR - len(hdr))
    blob = bytearray(hdr)
    for sec in sections:
        blob += sec + b"\0" * (-len(sec) % 4)
    Path(path).parent.mkdir(parents=True, exist_ok=True)
    Path(path).write_bytes(blob)
    print("image %s: %d bytes (nodes %d, records %d, edges %d, names %d, places %d)"
          % (path, len(blob), n, nrec, len(edges), len(names), len(places)), file=sys.stderr)
    for nm, sec in zip(("cells", "node index", "node pos", "records", "edges", "name index", "names", "places"),
                       sections):
        print("  %-10s %8d" % (nm, len(sec)), file=sys.stderr)
    return new


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("pbf")
    ap.add_argument("-o", "--out")
    ap.add_argument("--check", type=int, default=0)
    ap.add_argument("--cases", help="write random trips for the C test: from to weight (image node ids)")
    ap.add_argument("--places", default="build/maps/places.txt", help="from make roads (same order as the UI)")
    a = ap.parse_args()
    nodes, edges = read_graph(a.pbf)
    node_list = list(nodes)
    ids, out = build_arcs(node_list, edges)
    out0 = [dict(d) for d in out]
    n = len(node_list)
    t0 = time.time()
    rank = contract(n, out)
    print("contraction %.0f s" % (time.time() - t0), file=sys.stderr)
    up_f = [[] for _ in range(n)]
    up_b = [[] for _ in range(n)]
    arcs = 0
    for u in range(n):
        for v, (w, _) in out[u].items():
            arcs += 1
            if rank[v] > rank[u]:
                up_f[u].append((v, w))
            else:
                up_b[v].append((u, w))
    print("%d arcs in the hierarchy" % arcs, file=sys.stderr)
    if a.out:
        import zlib
        txt = Path(a.places).read_text()
        places = [(float(l.split("|")[1]), float(l.split("|")[2])) for l in txt.splitlines() if l]
        new = write_image(a.out, nodes, node_list, ids, edges, out, rank, places, zlib.crc32(txt.encode()) & 0xFFFF)
        if a.cases:
            random.seed(7)
            with open(a.cases, "w") as f:
                for _ in range(300):
                    s_, t_ = random.randrange(n), random.randrange(n)
                    d = dijkstra(s_, t_, out0)
                    f.write("%d %d %d\n" % (new[s_], new[t_], d if d < (1 << 60) else -1))
    if a.check:
        random.seed(1)
        bad, space = 0, []
        for _ in range(a.check):
            s, t = random.randrange(n), random.randrange(n)
            want = dijkstra(s, t, out0)
            got, sp = ch_query(s, t, up_f, up_b)
            space.append(sp)
            if want != got:
                bad += 1
        print("check: %d / %d trips differ; search space median %d, max %d"
              % (bad, a.check, sorted(space)[len(space) // 2], max(space)), file=sys.stderr)


if __name__ == "__main__":
    main()
