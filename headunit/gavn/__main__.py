"""Command line: python3 -m gavn <command> ...  (run from headunit/)."""

import argparse
import json
import os
import sys

from .dat import Dat, DatError
from .fat32 import Fat32
from .package import build, verify_image, DAT_NAMES
from .version import Release, program_version


def load_release(path):
    with open(path) as f:
        return Release(**json.load(f))


def cmd_info(a):
    d = Dat.load(a.dat)
    print("%s.DAT  product %s  base %#x  image %d bytes" % (d.kind, d.product, d.base, d.image_size))
    print("version 51.%s  program %s" % (d.header_version, program_version(d) or "-"))
    print("checksum %#010x %s" % (d.stored_crc, "OK" if d.stored_crc == d.computed_crc() else "BAD"))
    print("modules %d  files %d" % (d.module_count, d.file_count))
    for p in d.problems():
        print("PROBLEM", p)
    return 1 if d.problems() else 0


def cmd_files(a):
    d = Dat.load(a.dat)
    for f in d.files():
        print("%#010x %9d %s%s" % (d.base + f.data_off, f.size, f.name, "  (compressed)" if f.compressed else ""))


def cmd_modules(a):
    d = Dat.load(a.dat)
    for m in d.modules():
        secs = " ".join("%#x+%#x" % (s.data_off, s.psize) for s in m.sections)
        print("%3d %-28s vbase %#010x  %s" % (m.index, m.name, m.vbase, secs))


def cmd_extract(a):
    d = Dat.load(a.dat)
    os.makedirs(a.out, exist_ok=True)
    for f in d.files():
        if f.compressed:
            print("skip (compressed) %s" % f.name)
            continue
        with open(os.path.join(a.out, f.name), "wb") as o:
            o.write(d.read_file(f.name))
        print("%9d %s" % (f.size, f.name))


def cmd_card_extract(a):
    fs = Fat32(a.image)
    os.makedirs(a.out, exist_ok=True)
    for n in DAT_NAMES:
        with open(os.path.join(a.out, n + ".DAT"), "wb") as o:
            o.write(fs.read(n + ".DAT"))
        print("extracted %s.DAT" % n)


def cmd_build(a):
    build(a.stock, a.out, load_release(a.release), ui_movie=a.ui, maps_dir=a.maps)


def cmd_verify(a):
    print(verify_image(a.image, a.stock, a.ui))


def main(argv=None):
    p = argparse.ArgumentParser(prog="gavn", description=__doc__)
    sub = p.add_subparsers(dest="cmd", required=True)
    for name, fn, args in [
        ("info", cmd_info, ["dat"]),
        ("files", cmd_files, ["dat"]),
        ("modules", cmd_modules, ["dat"]),
        ("extract", cmd_extract, ["dat", "out"]),
        ("card-extract", cmd_card_extract, ["image", "out"]),
    ]:
        q = sub.add_parser(name)
        for x in args:
            q.add_argument(x)
        q.set_defaults(fn=fn)
    q = sub.add_parser("build", help="build an update card image")
    q.add_argument("--stock", required=True, help="stock card image (never modified)")
    q.add_argument("--release", required=True, help="release.json")
    q.add_argument("--ui", help="UI movie to install as Contents_10GAVN.swf")
    q.add_argument("--maps", help="folder to add to the card root (MAPS)")
    q.add_argument("--out", required=True)
    q.set_defaults(fn=cmd_build)
    q = sub.add_parser("verify", help="check a finished card against the stock card")
    q.add_argument("image")
    q.add_argument("--stock", required=True)
    q.add_argument("--ui")
    q.set_defaults(fn=cmd_verify)
    a = p.parse_args(argv)
    try:
        return a.fn(a) or 0
    except (DatError, OSError, ValueError) as e:
        print("error: %s" % e, file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
