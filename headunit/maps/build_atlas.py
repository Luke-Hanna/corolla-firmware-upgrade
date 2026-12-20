#!/usr/bin/env python3
"""Build the offline map atlas for the SD card.

Pages are 480 x 272 JPEGs cut from the Web Mercator map at fixed zoom
levels, in a folder tree the head unit's picture viewer can walk:

    MAPS/Z<z>/B<bx>_<by>/X<gx>_Y<gy>.jpg      bx = gx // 3, by = gy // 3

Page (gx, gy) at zoom z covers Mercator pixels [gx*480, gx*480+480) x
[gy*272, gy*272+272) of the 256 * 2^z world; the UI (40-nav.as, M_page)
does the same sum, so no index is needed. A folder holds at most 3 x 3
pages because the viewer's list shows six entries at a time.

Map data (c) OpenStreetMap contributors. Tiles are fetched once, slowly,
and cached; --offline builds from the cache alone.

    python3 headunit/maps/build_atlas.py --out build/atlas --cache ~/.cache/soekul-tiles
"""
import argparse
import math
import sys
import time
import urllib.request
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

PAGE_W, PAGE_H = 480, 272
BLOCK = 3
TILE_URL = "https://tile.openstreetmap.de/%d/%d/%d.png"
USER_AGENT = "soekul-atlas/2 (one-time personal offline map)"
ATTRIBUTION = "\u00a9 OpenStreetMap contributors"

# (zoom, west, south, east, north)
MELBOURNE = (144.60, -38.10, 145.45, -37.55)
SYDNEY = (150.80, -34.10, 151.35, -33.70)
BRISBANE = (152.85, -27.65, 153.45, -27.10)
PERTH = (115.70, -32.40, 116.25, -31.75)
ADELAIDE = (138.45, -35.20, 138.75, -34.75)
AUSTRALIA = (112.0, -44.0, 154.5, -9.5)

MANIFEST = [(14,) + MELBOURNE, (13,) + MELBOURNE, (12,) + MELBOURNE, (11,) + MELBOURNE,
            (12,) + SYDNEY, (12,) + BRISBANE, (12,) + PERTH, (12,) + ADELAIDE,
            (6,) + AUSTRALIA, (5,) + AUSTRALIA]


def mercator(lon, lat, z):
    s = 256 * 2 ** z
    r = math.radians(lat)
    return (lon + 180) / 360 * s, (1 - math.log(math.tan(r) + 1 / math.cos(r)) / math.pi) / 2 * s


def page_of(lat, lon, z):
    x, y = mercator(lon, lat, z)
    return int(x // PAGE_W), int(y // PAGE_H)


def page_path(z, gx, gy):
    return Path("MAPS") / ("Z%d" % z) / ("B%d_%d" % (gx // BLOCK, gy // BLOCK)) / ("X%d_Y%d.jpg" % (gx, gy))


class Tiles:
    def __init__(self, cache, offline, delay):
        self.cache, self.offline, self.delay = Path(cache), offline, delay
        self.fetched = self.missing = 0

    def get(self, z, x, y):
        path = self.cache / str(z) / str(x) / ("%d.png" % y)
        if path.exists() and path.stat().st_size:
            return Image.open(path).convert("RGB")
        if self.offline:
            self.missing += 1
            return None
        path.parent.mkdir(parents=True, exist_ok=True)
        for attempt in range(3):
            try:
                req = urllib.request.Request(TILE_URL % (z, x, y), headers={"User-Agent": USER_AGENT})
                with urllib.request.urlopen(req, timeout=20) as r:
                    data = r.read()
                if data[:4] != b"\x89PNG":
                    raise ValueError("not a PNG")
                path.write_bytes(data)
                self.fetched += 1
                time.sleep(self.delay)
                return Image.open(path).convert("RGB")
            except Exception:
                time.sleep(2 * (attempt + 1))
        self.missing += 1
        return None


def font(size):
    for p in ("/usr/share/fonts/TTF/DejaVuSans.ttf", "/usr/share/fonts/dejavu/DejaVuSans.ttf",
              "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"):
        if Path(p).exists():
            return ImageFont.truetype(p, size)
    return ImageFont.load_default()


def render_page(tiles, z, gx, gy, small):
    """The whole page is map (the UI places pages every 272 px, so a page that
    left rows out would leave gaps); attribution goes in a small box on top."""
    px0, py0 = gx * PAGE_W, gy * PAGE_H
    page = Image.new("RGB", (PAGE_W, PAGE_H), (16, 20, 26))
    for ty in range(py0 // 256, (py0 + PAGE_H - 1) // 256 + 1):
        for tx in range(px0 // 256, (px0 + PAGE_W - 1) // 256 + 1):
            if 0 <= tx < 2 ** z and 0 <= ty < 2 ** z:
                t = tiles.get(z, tx, ty)
                if t is not None:
                    page.paste(t, (tx * 256 - px0, ty * 256 - py0))
    d = ImageDraw.Draw(page, "RGBA")
    text = "%s   Z%d X%d Y%d" % (ATTRIBUTION, z, gx, gy)
    w = d.textlength(text, font=small)
    d.rectangle((PAGE_W - w - 10, PAGE_H - 13, PAGE_W, PAGE_H), fill=(10, 12, 16, 170))
    d.text((PAGE_W - w - 5, PAGE_H - 12), text, font=small, fill=(200, 200, 205, 255))
    return page


def build(out, tiles, manifest, quality):
    small = font(8)
    pages = 0
    for z, west, south, east, north in manifest:
        gx0, gy0 = page_of(north, west, z)
        gx1, gy1 = page_of(south, east, z)
        print("zoom %2d: %d x %d pages" % (z, gx1 - gx0 + 1, gy1 - gy0 + 1), flush=True)
        for gy in range(gy0, gy1 + 1):
            for gx in range(gx0, gx1 + 1):
                dest = Path(out) / page_path(z, gx, gy)
                dest.parent.mkdir(parents=True, exist_ok=True)
                render_page(tiles, z, gx, gy, small).save(dest, quality=quality)
                pages += 1
    return pages


def main():
    ap = argparse.ArgumentParser(description="Build the SOEKUL map atlas (MAPS/ folder for the SD card).")
    ap.add_argument("--out", default="build/atlas", help="folder that receives MAPS/")
    ap.add_argument("--cache", default=str(Path.home() / ".cache" / "soekul-tiles"), help="tile cache folder")
    ap.add_argument("--offline", action="store_true", help="use cached tiles only")
    ap.add_argument("--delay", type=float, default=1.0, help="seconds between tile downloads")
    ap.add_argument("--quality", type=int, default=85)
    a = ap.parse_args()
    tiles = Tiles(a.cache, a.offline, a.delay)
    t0 = time.time()
    n = build(a.out, tiles, MANIFEST, a.quality)
    print("%d pages in %.0f s; %d tiles downloaded, %d missing" % (n, time.time() - t0, tiles.fetched, tiles.missing))
    return 1 if tiles.missing and not a.offline else 0


if __name__ == "__main__":
    sys.exit(main())
