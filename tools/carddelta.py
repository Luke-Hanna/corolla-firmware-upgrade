#!/usr/bin/env python3
"""Store a card image as the 4 MiB chunks where it differs from another image.

A built card differs from the stock card in a few dozen MB, so a delta carries a
card image (e.g. the last one written, which `make sd` needs) where the whole
4 GB would not fit.

  python3 tools/carddelta.py make  --base sd-original.img --image build/card-0834.img --out card-0834.delta
  python3 tools/carddelta.py apply --base sd-original.img --delta card-0834.delta --out build/card-0834.img

`apply` checks the base is the one the delta was made from and the result is
byte-identical to the original image (sha1 of each).
"""
import argparse
import hashlib
import struct
import sys

MAGIC = b"SOEKULD1"
CHUNK = 4 << 20


def sha1_file(path):
    h = hashlib.sha1()
    with open(path, "rb") as f:
        for b in iter(lambda: f.read(CHUNK), b""):
            h.update(b)
    return h.digest()


def make(a):
    with open(a.base, "rb") as base, open(a.image, "rb") as img:
        changed, size, i = [], 0, 0
        while True:
            x, y = base.read(CHUNK), img.read(CHUNK)
            if not x and not y:
                break
            if len(x) != len(y):
                sys.exit("the two images differ in size")
            if x != y:
                changed.append((i * CHUNK, y))
            size += len(y)
            i += 1
    with open(a.out, "wb") as o:
        o.write(MAGIC + struct.pack("<QI", size, len(changed)) + sha1_file(a.base) + sha1_file(a.image))
        for off, data in changed:
            o.write(struct.pack("<QI", off, len(data)) + data)
    print("%d chunks (%.0f MB) differ; wrote %s" % (len(changed), len(changed) * CHUNK / 1e6, a.out))


def apply(a):
    with open(a.delta, "rb") as d:
        if d.read(8) != MAGIC:
            sys.exit("not a card delta")
        size, count = struct.unpack("<QI", d.read(12))
        base_sha, img_sha = d.read(20), d.read(20)
        print("checking the base image...", flush=True)
        if sha1_file(a.base) != base_sha:
            sys.exit("the base image is not the one this delta was made from")
        with open(a.base, "rb") as base, open(a.out, "wb") as out:
            for b in iter(lambda: base.read(CHUNK), b""):
                out.write(b)
            for _ in range(count):
                off, n = struct.unpack("<QI", d.read(12))
                out.seek(off)
                out.write(d.read(n))
            out.truncate(size)
    print("checking the result...", flush=True)
    if sha1_file(a.out) != img_sha:
        sys.exit("RESULT DIFFERS from the original image: do not use " + a.out)
    print("%s rebuilt, identical to the original" % a.out)


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    m = sub.add_parser("make")
    m.add_argument("--base", required=True)
    m.add_argument("--image", required=True)
    m.add_argument("--out", required=True)
    m.set_defaults(fn=make)
    ap = sub.add_parser("apply")
    ap.add_argument("--base", required=True)
    ap.add_argument("--delta", required=True)
    ap.add_argument("--out", required=True)
    ap.set_defaults(fn=apply)
    a = p.parse_args()
    a.fn(a)


if __name__ == "__main__":
    main()
