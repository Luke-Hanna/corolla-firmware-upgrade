"""DAT containers and the Windows CE ROM image inside them.

A DAT is a 512-byte header followed by a ROM image that the head unit maps at a
fixed address ("base"). All pointers inside the image are absolute virtual
addresses, so an image offset is always `pointer - base`.

Header (little-endian):

    0x00  4  magic: b"tObE" (EB), b"nIaM" (MM), b"sOgR" (RG), b"pAnS" (SS)
    0x04  4  sparse CRC-32 of the image (see crc.py)
    0x08  4  load base
    0x0C  4  image size (file size - 512)
    0x10  4  flags
    0x14 16  product, e.g. b"11G-AVN_CBU_DA"
    0x24  1  type: EB 0x01, RG 0x02, MM 0x10, SS 0x20
    0x25  1  0x51
    0x26  2  version, BCD: 08 28 is shown by the unit as "51.0828"
    0x28  3  build date, BCD YY MM DD
    0x2B  1  build stamp byte (kept)

Image: a ROMHDR pointer sits at image offset 0x44 (zero in SS.DAT, which is a
RAM snapshot, not a ROM). The 84-byte ROMHDR is followed by the module table
(32 bytes per module) and then the FILES table (28 bytes per file).
"""

import struct
from dataclasses import dataclass

from .crc import sparse_crc

HEADER_SIZE = 512
ROMHDR_SIZE = 84
TOC_ENTRY = 32
FILE_ENTRY = 28
FILE_ATTRIBUTE_COMPRESSED = 0x800

MAGICS = {b"tObE": "EB", b"nIaM": "MM", b"sOgR": "RG", b"pAnS": "SS"}


class DatError(Exception):
    pass


@dataclass
class RomFile:
    """One entry of the ROM's FILES table.

    Entry layout: attrs, filetime (8), real size, stored size, name pointer,
    data pointer.
    """
    index: int
    entry_off: int      # image offset of the 28-byte table entry
    attrs: int
    size: int
    stored_size: int
    name: str
    data_off: int       # image offset of the file data

    @property
    def compressed(self) -> bool:
        return bool(self.attrs & FILE_ATTRIBUTE_COMPRESSED)


@dataclass
class Section:
    rva: int
    vsize: int
    psize: int
    data_off: int       # image offset of the section's bytes in ROM
    flags: int


@dataclass
class Module:
    """One executable or DLL in the ROM (XIP: code runs straight from ROM).

    TOC entry: attrs, filetime (8), size, name pointer, e32 pointer,
    o32 pointer, load offset. The e32 header gives the preferred load address
    (vbase); each o32 entry describes one section.
    """
    index: int
    name: str
    size: int
    vbase: int
    sections: list

    def image_offset(self, va: int):
        """Image offset of a preferred virtual address inside this module."""
        for s in self.sections:
            start = self.vbase + s.rva
            if start <= va < start + s.psize:
                return s.data_off + (va - start)
        return None

    def virtual_address(self, image_off: int):
        for s in self.sections:
            if s.data_off <= image_off < s.data_off + s.psize:
                return self.vbase + s.rva + (image_off - s.data_off)
        return None


class Dat:
    def __init__(self, raw: bytes, label: str = ""):
        if len(raw) <= HEADER_SIZE:
            raise DatError("too short to be a DAT")
        self.raw = bytearray(raw)
        self.label = label
        if self.magic not in MAGICS:
            raise DatError("unknown magic %r" % self.magic)
        self._parse_romhdr()

    @classmethod
    def load(cls, path):
        with open(path, "rb") as f:
            return cls(f.read(), str(path))

    def save(self, path):
        with open(path, "wb") as f:
            f.write(self.raw)

    # ---------------------------------------------------------------- header
    def _u32(self, off):
        return struct.unpack_from("<I", self.raw, off)[0]

    def _img_u32(self, off):
        return struct.unpack_from("<I", self.raw, HEADER_SIZE + off)[0]

    @property
    def magic(self):
        return bytes(self.raw[0:4])

    @property
    def kind(self):
        return MAGICS[self.magic]

    @property
    def stored_crc(self):
        return self._u32(0x04)

    @property
    def base(self):
        return self._u32(0x08)

    @property
    def product(self):
        return bytes(self.raw[0x14:0x24]).split(b"\0", 1)[0].decode("latin1")

    @property
    def header_version(self):
        """The 2-byte BCD version, as the unit shows it after "51.", e.g. "0828"."""
        return self.raw[0x26:0x28].hex()

    @property
    def image(self):
        return memoryview(self.raw)[HEADER_SIZE:]

    @property
    def image_size(self):
        return len(self.raw) - HEADER_SIZE

    def computed_crc(self):
        return sparse_crc(bytes(self.image))

    def refresh_crc(self):
        struct.pack_into("<I", self.raw, 0x04, self.computed_crc())

    def problems(self):
        """Everything that would make the unit reject this DAT. Empty = good."""
        out = []
        if self.stored_crc != self.computed_crc():
            out.append("checksum mismatch (stored %#010x, computed %#010x)"
                       % (self.stored_crc, self.computed_crc()))
        if self._u32(0x0C) != self.image_size:
            out.append("header image size %d != actual %d" % (self._u32(0x0C), self.image_size))
        if self.romhdr_off is not None:
            physlast = self._img_u32(self.romhdr_off + 12)
            if physlast != self.base + self.image_size:
                out.append("ROMHDR physlast %#x != base + size %#x"
                           % (physlast, self.base + self.image_size))
        return out

    # ---------------------------------------------------------------- ROM tables
    def _parse_romhdr(self):
        ptr = self._img_u32(0x44)
        off = ptr - self.base
        if ptr == 0 or not 0 <= off <= self.image_size - ROMHDR_SIZE:
            self.romhdr_off = None
            self.module_count = self.file_count = 0
            return
        self.romhdr_off = off
        self.module_count = self._img_u32(off + 16)
        self.file_count = self._img_u32(off + 48)
        self.toc_off = off + ROMHDR_SIZE
        self.files_off = self.toc_off + self.module_count * TOC_ENTRY
        if self.files_off + self.file_count * FILE_ENTRY > self.image_size:
            raise DatError("FILES table runs past the image")

    def _cstr(self, va):
        off = va - self.base
        img = self.image
        if not 0 <= off < len(img):
            return ""
        end = bytes(img[off:off + 260]).find(b"\0")
        return bytes(img[off:off + (end if end >= 0 else 260)]).decode("latin1")

    def files(self):
        out = []
        for i in range(self.file_count):
            eo = self.files_off + i * FILE_ENTRY
            attrs, _t0, _t1, size, stored, name_va, data_va = struct.unpack_from(
                "<7I", self.raw, HEADER_SIZE + eo)
            out.append(RomFile(i, eo, attrs, size, stored, self._cstr(name_va), data_va - self.base))
        return out

    def file(self, name):
        for f in self.files():
            if f.name == name:
                return f
        raise DatError("%s has no file %r" % (self.kind, name))

    def read_file(self, name) -> bytes:
        f = self.file(name)
        if f.compressed:
            raise DatError("%s is stored compressed; this toolkit does not decompress" % name)
        return bytes(self.image[f.data_off:f.data_off + f.size])

    def modules(self):
        out = []
        for i in range(self.module_count):
            eo = self.toc_off + i * TOC_ENTRY
            _a, _t0, _t1, size, name_va, e32_va, o32_va, _load = struct.unpack_from(
                "<8I", self.raw, HEADER_SIZE + eo)
            e32 = e32_va - self.base
            objcnt = struct.unpack_from("<H", self.raw, HEADER_SIZE + e32)[0]
            vbase = self._img_u32(e32 + 8)
            secs = []
            for s in range(objcnt):
                vs, rva, psize, data_va, _real, flags = struct.unpack_from(
                    "<6I", self.raw, HEADER_SIZE + o32_va - self.base + s * 24)
                if 0 <= data_va - self.base < self.image_size:
                    secs.append(Section(rva, vs, psize, data_va - self.base, flags))
            out.append(Module(i, self._cstr(name_va), size, vbase, secs))
        return out

    # ---------------------------------------------------------------- editing
    def replace_file(self, name, data: bytes):
        """Overwrite a ROM file in place. The new data must fit in the old slot.

        The DAT keeps its exact size (the in-car update refuses anything else);
        the rest of the old slot is zeroed and both size fields are updated.
        """
        f = self.file(name)
        if f.compressed:
            raise DatError("%s is stored compressed; refusing to overwrite it raw" % name)
        if len(data) > f.size:
            raise DatError("%s: new data is %d bytes, the slot holds %d"
                           % (name, len(data), f.size))
        start = HEADER_SIZE + f.data_off
        self.raw[start:start + f.size] = bytes(data) + b"\0" * (f.size - len(data))
        struct.pack_into("<II", self.raw, HEADER_SIZE + f.entry_off + 12, len(data), len(data))
        self.refresh_crc()
