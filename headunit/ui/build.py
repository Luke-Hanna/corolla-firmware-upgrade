#!/usr/bin/env python3
"""Build the SOEKUL UI movie.

    python3 headunit/ui/build.py            car movie    -> build/ui/soekul.swf
    python3 headunit/ui/build.py --sim      + simulator  -> build/ui/soekul-sim.swf
    python3 headunit/ui/build.py --test     + tests      -> build/ui/soekul-test.swf

The movie is a bare 480x272 SWF 8 with one frame; all of the UI is the
ActionScript in src/ (concatenated in file-name order), compiled into the
frame by JPEXS Free Flash Decompiler (`-importScript`). Set FFDEC to the
path of ffdec.jar, or run tools/get-ffdec.sh to fetch it into tools/ffdec/.
"""
import argparse
import json
import os
import shutil
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
OUT_DIR = REPO / "build" / "ui"

W, H, FPS = 480, 272, 20
BACKGROUND = (0x0B, 0x0E, 0x13)   # stock uses #FF00FF, which flashes between screens


def find_ffdec():
    for c in (os.environ.get("FFDEC"), REPO / "tools" / "ffdec" / "ffdec.jar",
              Path.home() / "toyota-gavn" / "tools" / "ffdec" / "ffdec.jar"):
        if c and Path(c).is_file():
            return Path(c)
    sys.exit("ffdec.jar not found: set FFDEC or run tools/get-ffdec.sh")


def rect(xmin, ymin, xmax, ymax):
    vals = [xmin, xmax, ymin, ymax]
    nbits = max(v.bit_length() + 1 for v in vals)
    bits = format(nbits, "05b") + "".join(format(v, "0%db" % nbits) for v in vals)
    bits += "0" * (-len(bits) % 8)
    return bytes(int(bits[i:i + 8], 2) for i in range(0, len(bits), 8))


def tag(code, body):
    if len(body) < 0x3F:
        return struct.pack("<H", code << 6 | len(body)) + body
    return struct.pack("<HI", code << 6 | 0x3F, len(body)) + body


def skeleton():
    """One-frame SWF 8 with a placeholder DoAction that importScript replaces."""
    header = rect(0, 0, W * 20, H * 20) + struct.pack("<HH", FPS << 8, 1)
    placeholder = bytes([0x96, 0x03, 0x00, 0x00, 0x78, 0x00, 0x17, 0x00])   # push "x"; pop; end
    tags = (tag(69, b"\x00" * 4)            # FileAttributes
            + tag(9, bytes(BACKGROUND))     # SetBackgroundColor
            + tag(12, placeholder)          # DoAction
            + tag(1, b"")                   # ShowFrame
            + tag(0, b""))                  # End
    body = header + tags
    return b"FWS" + bytes([8]) + struct.pack("<I", 8 + len(body)) + body


ROADS = REPO / "build" / "maps" / "roads.as"   # `make roads` (optional: without it, NAV has no roads)


def sources(kind, extra=()):
    src = sorted((HERE / "src").glob("*.as"))
    if ROADS.exists():
        src = src[:1] + [ROADS] + src[1:]
    if kind == "car":
        return src
    # stand-in host objects right after the core, the native model at the end
    files = src[:1] + [HERE / "sim" / "host.as"] + src[1:] + [HERE / "sim" / "native.as"]
    if kind == "test":
        files += sorted((HERE / "tests").glob("*.as"))
    return files + [Path(e) for e in extra]


def release_header():
    """The card's version, so the movie shows the same number the unit does."""
    r = json.loads((HERE.parent / "release.json").read_text())
    return ('var SOEKUL_RELEASE = "51.%s";\nvar SOEKUL_PROGRAM = "%s";\nvar SOEKUL_DATE = "%s";\n'
            % (r["header"], r["program"], r["date"]))


def script(kind, extra=()):
    parts = ["// ---- release.json ----\n" + release_header()]
    for f in sources(kind, extra):
        parts.append("// ---- %s ----\n" % f.name)
        parts.append(f.read_text())
    return "\n".join(parts)


def build(kind, out=None, extra=()):
    out = Path(out) if out else OUT_DIR / {"car": "soekul.swf", "sim": "soekul-sim.swf", "test": "soekul-test.swf"}[kind]
    out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="soekul-ui-") as tmp:
        tmp = Path(tmp)
        skel = tmp / "skeleton.swf"
        skel.write_bytes(skeleton())
        frame = tmp / "scripts" / "frame_1"
        frame.mkdir(parents=True)
        text = script(kind, extra)
        (frame / "DoAction.as").write_text(text)
        shutil.copy(frame / "DoAction.as", out.with_suffix(".as"))   # the exact source compiled, for error lines
        r = subprocess.run(["java", "-jar", str(find_ffdec()), "-importScript", str(skel), str(out), str(tmp / "scripts")],
                           capture_output=True, text=True)
        log = r.stdout + r.stderr
        bad = [l for l in log.splitlines() if "SEVERE" in l or "Exception" in l or "rror" in l and "line" in l]
        if r.returncode != 0 or bad or not out.exists():
            print(log[-3000:])
            sys.exit("compile failed (line numbers refer to %s)" % out.with_suffix(".as"))
    print("built %s (%d bytes)" % (out, out.stat().st_size))
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--sim", action="store_true", help="include the desktop simulator")
    g.add_argument("--test", action="store_true", help="include the simulator and the tests")
    ap.add_argument("-o", "--out", help="output file")
    ap.add_argument("--with", dest="extra", action="append", default=[], metavar="FILE",
                    help="append this script to a --sim build (e.g. to open a given state for a screenshot)")
    a = ap.parse_args()
    if a.extra and not (a.sim or a.test):
        ap.error("--with needs --sim or --test (the car build never includes extra scripts)")
    build("test" if a.test else "sim" if a.sim else "car", a.out, a.extra)


if __name__ == "__main__":
    main()
