"""Build an update card image from the stock card, a UI movie and a release stamp.

    stock card image ──► read EB/MM/RG/SS.DAT
                         MM: Contents_10GAVN.swf := our UI movie (in place)
                         all four: release stamp (header + gavn_version.dat)
                         check: same sizes, valid checksums, and no byte differs
                                from stock outside the expected windows
    copy of the card ◄── DATs written over their original clusters
                         optional: MAPS/ folder added with mtools
                         re-read from the new image and compared

The stock card image is the only firmware input, so a build is reproducible
and never starts from a previously modified DAT.
"""

import os
import shutil
import subprocess

from .dat import Dat, DatError, HEADER_SIZE
from .fat32 import Fat32
from .version import Release, stamp

DAT_NAMES = ("EB", "MM", "RG", "SS")
# The only head unit this was built and tested for. A card for another model
# could leave that unit unbootable, so nothing else is accepted.
PRODUCT = "11G-AVN_CBU_DA"
UI_FILE = "Contents_10GAVN.swf"
# DAT header bytes a release may change: checksum, version, build date
HEADER_WINDOWS = [(0x04, 0x08), (0x26, 0x2B)]


def read_stock(card_image):
    fs = Fat32(card_image)
    dats = {}
    for n in DAT_NAMES:
        d = Dat(fs.read(n + ".DAT"), n)
        if d.product != PRODUCT:
            raise DatError("stock %s.DAT is for %r, not %s" % (n, d.product, PRODUCT))
        bad = d.problems()
        if bad:
            raise DatError("stock %s.DAT is not clean: %s" % (n, "; ".join(bad)))
        dats[n] = d
    return dats


def allowed_windows(stock: Dat, replaced_ui: bool):
    """Image-offset ranges a release may legitimately change in this DAT."""
    out = []
    if stock.romhdr_off is None:
        return out
    for f in stock.files():
        if f.name == "gavn_version.dat":
            out.append((f.data_off + 0x12, f.data_off + 0x19))
            out.append((f.entry_off + 12, f.entry_off + 20))   # size fields (unchanged in practice)
        if f.name == UI_FILE and replaced_ui:
            out.append((f.data_off, f.data_off + f.size))
            out.append((f.entry_off + 12, f.entry_off + 20))
    return out


def diff_ranges(a: bytes, b: bytes):
    out, i, n = [], 0, min(len(a), len(b))
    while i < n:
        if a[i] != b[i]:
            j = i
            while j < n and a[j] != b[j]:
                j += 1
            out.append((i, j))
            i = j
        else:
            i += 1
    return out


def check_against_stock(stock: Dat, new: Dat, replaced_ui: bool):
    """Raise DatError unless `new` is a legal release of `stock`."""
    name = stock.kind
    if len(new.raw) != len(stock.raw):
        raise DatError("%s.DAT changed size %d -> %d" % (name, len(stock.raw), len(new.raw)))
    bad = new.problems()
    if bad:
        raise DatError("%s.DAT: %s" % (name, "; ".join(bad)))
    for lo, hi in diff_ranges(bytes(stock.raw[:HEADER_SIZE]), bytes(new.raw[:HEADER_SIZE])):
        if not any(wl <= lo and hi <= wh for wl, wh in HEADER_WINDOWS):
            raise DatError("%s.DAT header changed outside the release fields at %#x" % (name, lo))
    windows = allowed_windows(stock, replaced_ui and name == "MM")
    for lo, hi in diff_ranges(bytes(stock.image), bytes(new.image)):
        if not any(wl <= lo and hi <= wh for wl, wh in windows):
            raise DatError("%s.DAT image changed outside the allowed windows at %#x..%#x"
                           % (name, lo, hi))


def build(card_image, out_image, release: Release, ui_movie=None, maps_dir=None, log=print):
    if os.path.exists(out_image):
        raise FileExistsError("refusing to overwrite %s" % out_image)
    stock = read_stock(card_image)
    new = {n: Dat(bytes(d.raw), n) for n, d in stock.items()}

    if ui_movie:
        with open(ui_movie, "rb") as f:
            swf = f.read()
        if swf[:3] not in (b"FWS", b"CWS"):
            raise DatError("%s is not a SWF movie" % ui_movie)
        new["MM"].replace_file(UI_FILE, swf)
        log("MM.DAT: %s <- %s (%d bytes)" % (UI_FILE, ui_movie, len(swf)))
    for n in DAT_NAMES:
        stamp(new[n], release)
    for n in DAT_NAMES:
        check_against_stock(stock[n], new[n], bool(ui_movie))
        log("%s.DAT: version 51.%s, checksum %#010x, size %d: OK"
            % (n, new[n].header_version, new[n].stored_crc, len(new[n].raw)))

    tmp = out_image + ".partial"
    shutil.copyfile(card_image, tmp)
    try:
        fs = Fat32(tmp)
        for n in DAT_NAMES:
            fs.overwrite_in_place(n + ".DAT", bytes(new[n].raw))
        if maps_dir:
            add_folder(tmp, fs.offset, maps_dir)
            log("added %s" % maps_dir)
        fs = Fat32(tmp)
        for n in DAT_NAMES:
            if fs.read(n + ".DAT") != bytes(new[n].raw):
                raise DatError("%s.DAT read back from the image does not match" % n)
        os.replace(tmp, out_image)
    finally:
        if os.path.exists(tmp):
            os.remove(tmp)
    log("wrote %s" % out_image)
    return new


def add_folder(image, partition_offset, folder):
    """Copy a folder into the card's root with mtools (mcopy -s)."""
    if shutil.which("mcopy") is None:
        raise RuntimeError("mtools (mcopy) is needed to add %s" % folder)
    subprocess.run(["mcopy", "-s", "-Q", "-i", "%s@@%d" % (image, partition_offset),
                    folder, "::/"], check=True)


def verify_image(card_image, stock_image, ui_expected=None):
    """Re-check a finished card against the stock card. Returns a report string."""
    stock = read_stock(stock_image)
    fs = Fat32(card_image)
    lines = []
    for n in DAT_NAMES:
        d = Dat(fs.read(n + ".DAT"), n)
        check_against_stock(stock[n], d, True)
        lines.append("%s.DAT 51.%s %#010x OK" % (n, d.header_version, d.stored_crc))
        if n == "MM" and ui_expected:
            with open(ui_expected, "rb") as f:
                if d.read_file(UI_FILE) != f.read():
                    raise DatError("the UI movie on the card is not %s" % ui_expected)
            lines.append("MM.DAT carries %s" % ui_expected)
    return "\n".join(lines)
