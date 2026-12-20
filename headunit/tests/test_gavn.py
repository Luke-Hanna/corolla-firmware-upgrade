"""Tests for the gavn toolkit on a small synthetic DAT (no Toyota files needed).

    cd headunit && python3 -m unittest discover -s tests

With GAVN_STOCK_CARD set to an image of the stock update card, the tests
also check the real DATs.
"""
import os
import struct
import sys
import unittest
import zlib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from gavn import Dat, DatError, Release, sparse_crc            # noqa: E402
from gavn.package import check_against_stock                   # noqa: E402
from gavn.version import PRODUCT, bcd, program_version, stamp  # noqa: E402

BASE = 0x8C000000
IMAGE = 0x3000
ROMHDR = 0x1000


def make_dat(files):
    """A main-image DAT with a ROMHDR and an uncompressed FILES table."""
    img = bytearray(IMAGE)
    struct.pack_into("<I", img, 0x44, BASE + ROMHDR)
    struct.pack_into("<I", img, ROMHDR + 12, BASE + IMAGE)      # physlast
    struct.pack_into("<I", img, ROMHDR + 16, 0)                 # modules
    struct.pack_into("<I", img, ROMHDR + 48, len(files))        # files
    table = ROMHDR + 84
    data = 0x2000
    names = 0x1800
    for i, (name, blob) in enumerate(files):
        img[names:names + len(name)] = name.encode()
        img[data:data + len(blob)] = blob
        struct.pack_into("<7I", img, table + i * 28, 0, 0, 0, len(blob), len(blob), BASE + names, BASE + data)
        names += len(name) + 1
        data += (len(blob) + 15) & ~15
    hdr = bytearray(512)
    hdr[0:4] = b"nIaM"
    struct.pack_into("<I", hdr, 0x08, BASE)
    struct.pack_into("<I", hdr, 0x0C, IMAGE)
    hdr[0x14:0x24] = PRODUCT
    hdr[0x26:0x28] = b"\x08\x08"
    d = Dat(bytes(hdr + img), "test")
    d.refresh_crc()
    return d


def version_file(major=4, minor=0x57):
    v = bytearray(32)
    v[0:16] = PRODUCT
    v[0x12] = major
    v[0x13] = minor
    return bytes(v)


class Crc(unittest.TestCase):
    def test_sparse_crc_reads_four_bytes_per_block(self):
        image = bytes(range(256)) * 64          # 16 KiB = 4 blocks
        expect = zlib.crc32(b"".join(image[i:i + 4] for i in range(0, len(image), 0x1000)))
        self.assertEqual(sparse_crc(image), expect)

    def test_other_bytes_do_not_count(self):
        a = bytearray(0x2000)
        b = bytearray(a)
        b[0x10] = 0xFF
        self.assertEqual(sparse_crc(bytes(a)), sparse_crc(bytes(b)))
        b[0x1000] = 0xFF
        self.assertNotEqual(sparse_crc(bytes(a)), sparse_crc(bytes(b)))


class DatFile(unittest.TestCase):
    def setUp(self):
        self.dat = make_dat([("gavn_version.dat", version_file()), ("Contents_10GAVN.swf", b"FWS" + b"x" * 200)])

    def test_clean(self):
        self.assertEqual(self.dat.problems(), [])
        self.assertEqual(self.dat.kind, "MM")
        self.assertEqual(self.dat.product, "11G-AVN_CBU_DA")
        self.assertEqual([f.name for f in self.dat.files()], ["gavn_version.dat", "Contents_10GAVN.swf"])

    def test_checksum_mismatch_is_reported(self):
        self.dat.raw[512 + 0x1000] ^= 1
        self.assertTrue(any("checksum" in p for p in self.dat.problems()))

    def test_replace_smaller_keeps_size(self):
        size = len(self.dat.raw)
        self.dat.replace_file("Contents_10GAVN.swf", b"FWS-new")
        self.assertEqual(len(self.dat.raw), size)
        self.assertEqual(self.dat.read_file("Contents_10GAVN.swf"), b"FWS-new")
        self.assertEqual(self.dat.problems(), [])

    def test_replace_larger_is_refused(self):
        with self.assertRaises(DatError):
            self.dat.replace_file("Contents_10GAVN.swf", b"x" * 1000)

    def test_unknown_file(self):
        with self.assertRaises(DatError):
            self.dat.read_file("nope")


class Versions(unittest.TestCase):
    def test_bcd(self):
        self.assertEqual(bcd(83), 0x83)
        self.assertEqual(bcd(9), 0x09)
        with self.assertRaises(ValueError):
            bcd(100)

    def test_release_must_be_decimal(self):
        for bad in ("080A", "829", "08290"):
            with self.assertRaises(ValueError):
                Release(bad, "4.83", "2026-12-20", "12:00")
        with self.assertRaises(ValueError):
            Release("0829", "4.8", "2026-12-20", "12:00")

    def test_stamp(self):
        stock = make_dat([("gavn_version.dat", version_file()), ("Contents_10GAVN.swf", b"FWS" + b"x" * 200)])
        new = Dat(bytes(stock.raw))
        stamp(new, Release("0829", "4.83", "2026-12-20", "12:34"))
        self.assertEqual(new.header_version, "0829")
        self.assertEqual(bytes(new.raw[0x28:0x2B]), b"\x26\x12\x20")
        self.assertEqual(program_version(new), "4.83")
        v = new.read_file("gavn_version.dat")
        self.assertEqual(v[0x14:0x19], b"\x26\x12\x20\x12\x34")
        self.assertEqual(new.problems(), [])
        check_against_stock(stock, new, replaced_ui=False)

    def test_change_outside_windows_is_caught(self):
        stock = make_dat([("gavn_version.dat", version_file())])
        new = Dat(bytes(stock.raw))
        new.raw[512 + 0x2800] = 1
        new.refresh_crc()
        with self.assertRaises(DatError):
            check_against_stock(stock, new, replaced_ui=False)

    def test_ui_window_only_when_replacing(self):
        stock = make_dat([("gavn_version.dat", version_file()), ("Contents_10GAVN.swf", b"FWS" + b"x" * 200)])
        new = Dat(bytes(stock.raw))
        new.replace_file("Contents_10GAVN.swf", b"FWS-new")
        check_against_stock(stock, new, replaced_ui=True)
        with self.assertRaises(DatError):
            check_against_stock(stock, new, replaced_ui=False)


@unittest.skipUnless(os.environ.get("GAVN_STOCK_CARD"), "GAVN_STOCK_CARD not set")
class StockCard(unittest.TestCase):
    def test_stock_dats_are_clean(self):
        from gavn.package import read_stock
        dats = read_stock(os.environ["GAVN_STOCK_CARD"])
        self.assertEqual(sorted(dats), ["EB", "MM", "RG", "SS"])
        mm = dats["MM"]
        self.assertGreater(mm.file("Contents_10GAVN.swf").size, 1000000)


if __name__ == "__main__":
    unittest.main()
