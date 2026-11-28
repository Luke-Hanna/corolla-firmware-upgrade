#!/usr/bin/env python3
"""GAVN firmware and SD-card toolkit.

Self-contained parser/repacker for Fujitsu TEN GAVN WinCE .DAT containers and
for the FAT32 SD-card images that carry them.  Requires only Python 3 stdlib.
"""

import argparse
import hashlib
import json
import os
import struct
import sys

CRC_TABLE = []
for _i in range(256):
    _c = _i
    for _ in range(8):
        _c = (_c >> 1) ^ 0xEDB88320 if _c & 1 else _c >> 1
    CRC_TABLE.append(_c)


def sparse_crc(data):
    """ReadyGuard sparse CRC-32 over the first 4 bytes of every 0x1000 block."""
    u = 0xFFFFFFFF
    for i in range(0, len(data), 0x1000):
        block = data[i:i + 4]
        if len(block) < 4:
            block = block + b"\0" * (4 - len(block))
        for b in block:
            u = CRC_TABLE[(b ^ u) & 0xFF] ^ (u >> 8)
    return (~u) & 0xFFFFFFFF


def u16(b, o):
    return struct.unpack_from("<H", b, o)[0]


def u32(b, o):
    return struct.unpack_from("<I", b, o)[0]


def p32(b, o, v):
    struct.pack_into("<I", b, o, v)


def align4(n):
    return (n + 3) & ~3


def sha256(data):
    return hashlib.sha256(data).hexdigest()


class DatError(Exception):
    pass


class Dat:
    """One 512-byte-header DAT container plus its WinCE ROM image."""

    HEADER = 512

    def __init__(self, path):
        self.path = path
        self.raw = bytearray(open(path, "rb").read())
        if len(self.raw) <= self.HEADER:
            raise DatError("DAT is too short")
        self.img = self.raw[self.HEADER:]
        self.magic = bytes(self.raw[0:4])
        self.stored_crc = u32(self.raw, 4)
        self.base = u32(self.raw, 8)
        self.header_size = u32(self.raw, 12)
        self.flags = u32(self.raw, 16)
        self.product = bytes(self.raw[0x14:0x24]).split(b"\0", 1)[0].decode("latin1")
        self.type = self.raw[0x24]
        self.rh_ptr = u32(self.img, 0x44)
        self.rh_off = self.rh_ptr - self.base
        self.has_romhdr = self.rh_ptr != 0 and 0 <= self.rh_off <= len(self.img) - 84
        if self.has_romhdr:
            self.physfirst = u32(self.img, self.rh_off + 8)
            self.physlast = u32(self.img, self.rh_off + 12)
            self.nummods = u32(self.img, self.rh_off + 16)
            self.numfiles = u32(self.img, self.rh_off + 48)
            self.toc_off = self.rh_off + 84
            self.files_off = self.toc_off + self.nummods * 32
            self.files_end = self.files_off + self.numfiles * 28
            if self.files_off < 0 or self.files_end > len(self.img):
                raise DatError("files table outside image")
        else:
            self.physfirst = self.base
            self.physlast = self.base + len(self.img)
            self.nummods = 0
            self.numfiles = 0
            self.toc_off = 0
            self.files_off = 0
            self.files_end = 0

    @classmethod
    def create_from_image(cls, raw, path="<memory>"):
        obj = cls.__new__(cls)
        obj.path = path
        obj.raw = bytearray(raw)
        obj.img = obj.raw[cls.HEADER:]
        obj.magic = bytes(obj.raw[0:4])
        obj.stored_crc = u32(obj.raw, 4)
        obj.base = u32(obj.raw, 8)
        obj.header_size = u32(obj.raw, 12)
        obj.flags = u32(obj.raw, 16)
        obj.product = bytes(obj.raw[0x14:0x24]).split(b"\0", 1)[0].decode("latin1")
        obj.type = obj.raw[0x24]
        obj.rh_ptr = u32(obj.img, 0x44)
        obj.rh_off = obj.rh_ptr - obj.base
        obj.physfirst = u32(obj.img, obj.rh_off + 8)
        obj.physlast = u32(obj.img, obj.rh_off + 12)
        obj.nummods = u32(obj.img, obj.rh_off + 16)
        obj.numfiles = u32(obj.img, obj.rh_off + 48)
        obj.toc_off = obj.rh_off + 84
        obj.files_off = obj.toc_off + obj.nummods * 32
        obj.files_end = obj.files_off + obj.numfiles * 28
        return obj

    def name_at(self, addr):
        off = addr - self.base
        if not 0 <= off < len(self.img):
            return ""
        end = self.img.find(b"\0", off)
        if end < 0:
            end = len(self.img)
        return bytes(self.img[off:end]).decode("latin1")

    def entries(self):
        if not self.has_romhdr:
            raise DatError("DAT has no ROMHDR/file table")
        out = []
        for i in range(self.numfiles):
            off = self.files_off + i * 28
            v = struct.unpack_from("<7I", self.img, off)
            name_ptr, data_ptr = v[5], v[6]
            data_off = data_ptr - self.base
            name_off = name_ptr - self.base
            if not 0 <= data_off <= len(self.img):
                raise DatError("FILES[%d] data pointer outside image" % i)
            out.append({
                "index": i,
                "entry_off": off,
                "attrs": v[0],
                "size": v[3],
                "size2": v[4],
                "name_ptr": name_ptr,
                "data_ptr": data_ptr,
                "name_off": name_off,
                "data_off": data_off,
                "name": self.name_at(name_ptr),
            })
        return out

    def modules(self):
        if not self.has_romhdr:
            return []
        out = []
        for i in range(self.nummods):
            off = self.toc_off + i * 32
            v = struct.unpack_from("<8I", self.img, off)
            out.append({
                "index": i,
                "entry_off": off,
                "flags": v[0],
                "size": v[3],
                "name_ptr": v[4],
                "data_ptr": v[7],
                "name": self.name_at(v[4]),
            })
        return out

    def find(self, name):
        for e in self.entries():
            if e["name"] == name:
                return e
        raise DatError("no such file: %s" % name)

    def file_data(self, entry):
        return bytes(self.img[entry["data_off"]:entry["data_off"] + entry["size"]])

    def verified(self):
        return sparse_crc(bytes(self.img)) == self.stored_crc

    def _trailing_is_file_owned(self):
        if self.files_end == len(self.img):
            return True
        covered = bytearray(len(self.img) - self.files_end)
        for e in self.entries():
            for start, length in ((e["data_off"], e["size"]),
                                  (e["name_off"], len(e["name"].encode("latin1")) + 1)):
                if start < self.files_end:
                    continue
                lo = start - self.files_end
                hi = min(len(covered), lo + length)
                if lo < 0 or hi > len(covered):
                    return False
                covered[lo:hi] = b"\1" * (hi - lo)
        for i, b in enumerate(self.img[self.files_end:]):
            if b and not covered[i]:
                return False
        return True

    def add_supported(self):
        return self.has_romhdr and self._trailing_is_file_owned()

    def _sync_header(self):
        self.raw[self.HEADER:] = self.img
        self.header_size = len(self.img)
        p32(self.raw, 12, self.header_size)
        if self.has_romhdr:
            p32(self.raw, self.HEADER + self.rh_off + 12, self.base + len(self.img))
        self.stored_crc = sparse_crc(bytes(self.img))
        p32(self.raw, 4, self.stored_crc)
        if self.has_romhdr:
            self.numfiles = u32(self.img, self.rh_off + 48)
            self.files_end = self.files_off + self.numfiles * 28

    def replace(self, name, data):
        data = bytes(data)
        e = self.find(name)
        if len(data) <= e["size"]:
            off = e["data_off"]
            self.img[off:off + len(data)] = data
            self.img[off + len(data):off + e["size"]] = b"\0" * (e["size"] - len(data))
        else:
            off = align4(len(self.img))
            self.img += b"\0" * (off - len(self.img))
            self.img += data
            p32(self.img, e["entry_off"] + 24, self.base + off)
        p32(self.img, e["entry_off"] + 12, len(data))
        p32(self.img, e["entry_off"] + 16, len(data))
        self._sync_header()

    def add(self, name, data):
        if name in {e["name"] for e in self.entries()}:
            raise DatError("file already exists: %s" % name)
        if not self.add_supported():
            raise DatError("files table has unowned trailing data; add is unsafe")
        data = bytes(data)
        old = [(e["name"], self.file_data(e), e["attrs"]) for e in self.entries()]
        old.append((name, data, 0x20))
        prefix = bytes(self.img[:self.files_off])
        new = bytearray(prefix)
        table_off = len(new)
        new += b"\0" * (len(old) * 28)
        records = []
        for fname, fdata, attrs in old:
            new += b"\0" * ((align4(len(new)) - len(new)))
            data_off = len(new)
            new += fdata
            new += b"\0" * ((align4(len(new)) - len(new)))
            name_off = len(new)
            new += fname.encode("latin1") + b"\0"
            records.append((attrs, len(fdata), name_off, data_off))
        for i, (attrs, size, name_off, data_off) in enumerate(records):
            struct.pack_into("<7I", new, table_off + i * 28,
                             attrs, 0, 0, size, size,
                             self.base + name_off, self.base + data_off)
        self.img = new
        p32(self.img, self.rh_off + 48, len(old))
        self.numfiles = len(old)
        self._sync_header()

    def save(self, path=None):
        path = path or self.path
        with open(path, "wb") as f:
            f.write(self.raw)
        return path


class FAT32Entry:
    __slots__ = ("path", "name", "attr", "cluster", "size", "deleted", "is_dir")

    def __init__(self, path, name, attr, cluster, size, deleted, is_dir):
        self.path = path
        self.name = name
        self.attr = attr
        self.cluster = cluster
        self.size = size
        self.deleted = deleted
        self.is_dir = is_dir


class FAT32:
    """Minimal read-only FAT32 parser, optionally over an MBR disk image."""

    def __init__(self, image_path, partition_index=None):
        self.image_path = image_path
        self.f = open(image_path, "rb")
        self.size = os.path.getsize(image_path)
        self.partitions = self._find_partitions()
        if partition_index is None:
            if not self.partitions:
                raise DatError("no FAT32 partition found")
            partition_index = 0
        if partition_index >= len(self.partitions):
            raise DatError("partition index out of range")
        self.offset = self.partitions[partition_index]["offset"]
        self._parse_boot()
        self._fat = self._read(self.fat_offset, self.fat_size)

    def _read(self, off, n):
        self.f.seek(off)
        data = self.f.read(n)
        if len(data) != n:
            raise DatError("short read at %#x" % off)
        return data

    def _find_partitions(self):
        boot = self._read(0, 512)
        parts = []
        if boot[510:512] == b"\x55\xaa":
            for i in range(4):
                e = boot[446 + i * 16:462 + i * 16]
                if e[4] in (0x01, 0x04, 0x06, 0x0B, 0x0C, 0x0E):
                    lba = struct.unpack_from("<I", e, 8)[0]
                    count = struct.unpack_from("<I", e, 12)[0]
                    if lba and count:
                        parts.append({"index": i, "offset": lba * 512,
                                      "sectors": count, "type": e[4]})
        if not parts:
            parts.append({"index": 0, "offset": 0, "sectors": self.size // 512, "type": 0})
        return parts

    def _parse_boot(self):
        b = self._read(self.offset, 512)
        self.bytes_per_sector = u16(b, 11)
        self.sectors_per_cluster = b[13]
        self.reserved = u16(b, 14)
        self.num_fats = b[16]
        self.fat_size = u32(b, 36) * self.bytes_per_sector
        self.root_cluster = u32(b, 44)
        self.cluster_size = self.bytes_per_sector * self.sectors_per_cluster
        self.fat_offset = self.offset + self.reserved * self.bytes_per_sector
        self.data_offset = self.offset + (self.reserved + self.num_fats * u32(b, 36)) * self.bytes_per_sector

    def next_cluster(self, c):
        if c * 4 + 4 > len(self._fat):
            return 0x0FFFFFFF
        return u32(self._fat, c * 4) & 0x0FFFFFFF

    def chain(self, start, limit=1000000):
        out = []
        c = start
        seen = set()
        while 2 <= c < 0x0FFFFFF8 and c not in seen and len(out) < limit:
            out.append(c)
            seen.add(c)
            c = self.next_cluster(c)
        return out

    def cluster_off(self, c):
        return self.data_offset + (c - 2) * self.cluster_size

    def read_cluster(self, c):
        return self._read(self.cluster_off(c), self.cluster_size)

    def read_chain(self, start, size=None):
        data = bytearray()
        for c in self.chain(start):
            data += self.read_cluster(c)
        if size is not None:
            data = data[:size]
        return bytes(data)

    def read_contiguous(self, start, size):
        n = (size + self.cluster_size - 1) // self.cluster_size
        max_cluster = (self.size - self.data_offset) // self.cluster_size + 2
        if start < 2 or start + n > max_cluster:
            raise DatError("deleted extent outside partition: cluster %d size %d" % (start, size))
        data = b"".join(self.read_cluster(start + i) for i in range(n))
        return data[:size]

    def _dir_entries(self, cluster, include_deleted=False):
        raw = b"".join(self.read_cluster(c) for c in self.chain(cluster))
        lfn = {}
        for i in range(0, len(raw) - 31, 32):
            e = raw[i:i + 32]
            if e[0] == 0:
                break
            attr = e[11]
            if attr == 0x0F:
                seq = e[0] & 0x1F
                if seq:
                    part = e[1:11] + e[14:26] + e[28:32]
                    lfn[seq] = part.decode("utf-16le", "ignore").split("\0", 1)[0]
                continue
            if attr & 0x08:
                continue
            deleted = e[0] == 0xE5
            if deleted and not include_deleted:
                lfn = {}
                continue
            if deleted:
                name = "_" + e[1:8].decode("latin1").rstrip()
                ext = e[8:11].decode("latin1").rstrip()
                short = name + ("." + ext if ext else "")
                lfn = {}
                cluster = u16(e, 26) | (u16(e, 20) << 16)
                size = u32(e, 28)
                yield FAT32Entry("", short, attr, cluster, size, True, bool(attr & 0x10))
                continue
            name = e[0:8].decode("latin1").rstrip()
            ext = e[8:11].decode("latin1").rstrip()
            short = name + ("." + ext if ext else "")
            if e[0] == 0x05:
                short = "\xe5" + short[1:]
            if short in (".", ".."):
                lfn = {}
                continue
            long_name = "".join(lfn[k] for k in sorted(lfn)) if lfn else ""
            lfn = {}
            cluster = u16(e, 26) | (u16(e, 20) << 16)
            size = u32(e, 28)
            yield FAT32Entry("", long_name or short, attr, cluster, size, False, bool(attr & 0x10))

    def walk(self, include_deleted=False, start_cluster=None):
        seen = set()

        def rec(cluster, prefix):
            if cluster in seen:
                return
            seen.add(cluster)
            for e in self._dir_entries(cluster, include_deleted):
                e.path = prefix + e.name
                yield e
                if e.is_dir and not e.deleted and e.cluster >= 2:
                    yield from rec(e.cluster, e.path + "/")

        yield from rec(self.root_cluster if start_cluster is None else start_cluster, "")

    def extract(self, dest, include_deleted=False, recover_deleted=False, start_cluster=None):
        os.makedirs(dest, exist_ok=True)
        count = 0
        for e in self.walk(include_deleted, start_cluster):
            if e.is_dir:
                continue
            if e.deleted:
                if not recover_deleted:
                    continue
                data = self.read_chain(e.cluster, e.size)
                if len(data) < e.size:
                    data = self.read_contiguous(e.cluster, e.size)
                rel = os.path.join("_deleted", e.path)
            else:
                data = self.read_chain(e.cluster, e.size)
                rel = e.path
            if not data:
                continue
            p = os.path.join(dest, rel)
            os.makedirs(os.path.dirname(p) or dest, exist_ok=True)
            with open(p, "wb") as f:
                f.write(data)
            print("%10d %s" % (len(data), rel))
            count += 1
        return count


def cmd_info(args):
    d = Dat(args.dat)
    print("path        %s" % d.path)
    print("size        %d (%#x)" % (len(d.raw), len(d.raw)))
    print("magic       %r" % d.magic)
    print("base        %#x" % d.base)
    print("image       %d" % len(d.img))
    print("type        %#x" % d.type)
    print("flags       %#x" % d.flags)
    print("product     %s" % d.product)
    print("crc stored  %#010x" % d.stored_crc)
    print("crc calc    %#010x %s" % (sparse_crc(bytes(d.img)), "OK" if d.verified() else "MISMATCH"))
    print("romhdr      %s" % ("none" if not d.has_romhdr else "%#x (off %#x)" % (d.rh_ptr, d.rh_off)))
    print("physfirst   %#x" % d.physfirst)
    print("physlast    %#x %s" % (d.physlast, "OK" if d.physlast == d.base + len(d.img) else "MISMATCH"))
    print("modules     %d" % d.nummods)
    print("files       %d" % d.numfiles)
    print("files table %#x..%#x" % (d.files_off, d.files_end))
    print("trailing    %d bytes" % max(0, len(d.img) - d.files_end))
    print("add safe    %s" % ("yes" if d.add_supported() else "no"))
    return 0 if d.verified() else 1


def cmd_verify(args):
    d = Dat(args.dat)
    ok = d.verified()
    print("%s: %s (stored %#010x calc %#010x)" %
          (d.path, "OK" if ok else "MISMATCH", d.stored_crc, sparse_crc(bytes(d.img))))
    return 0 if ok else 1


def cmd_list(args):
    d = Dat(args.dat)
    for e in d.entries():
        print("%08x %7d %s" % (e["data_ptr"], e["size"], e["name"]))
    return 0


def cmd_modules(args):
    d = Dat(args.dat)
    for m in d.modules():
        print("%3d %08x %7d %s" % (m["index"], m["data_ptr"], m["size"], m["name"]))
    return 0


def cmd_extract(args):
    d = Dat(args.dat)
    os.makedirs(args.outdir, exist_ok=True)
    manifest = []
    for e in d.entries():
        data = d.file_data(e)
        p = os.path.join(args.outdir, e["name"])
        os.makedirs(os.path.dirname(p) or args.outdir, exist_ok=True)
        with open(p, "wb") as f:
            f.write(data)
        manifest.append({"name": e["name"], "size": len(data), "sha256": sha256(data)})
        print("%10d %s" % (len(data), e["name"]))
    with open(os.path.join(args.outdir, "MANIFEST.json"), "w") as f:
        json.dump(manifest, f, indent=2)
    return 0


def cmd_replace(args):
    d = Dat(args.dat)
    data = open(args.file, "rb").read()
    d.replace(args.name, data)
    out = args.output or args.dat
    d.save(out)
    print("wrote %s size %d crc %#010x" % (out, len(d.raw), d.stored_crc))
    return 0


def cmd_add(args):
    d = Dat(args.dat)
    data = open(args.file, "rb").read()
    d.add(args.name, data)
    out = args.output or args.dat
    d.save(out)
    print("wrote %s size %d crc %#010x" % (out, len(d.raw), d.stored_crc))
    return 0


def cmd_patch_crc(args):
    d = Dat(args.dat)
    d.stored_crc = sparse_crc(bytes(d.img))
    p32(d.raw, 4, d.stored_crc)
    out = args.output or args.dat
    d.save(out)
    print("wrote %s crc %#010x" % (out, d.stored_crc))
    return 0


def cmd_sd_info(args):
    fs = FAT32(args.image, args.partition)
    print("partitions:")
    for p in fs.partitions:
        print("  %d offset=%d (%#x) sectors=%d type=%#x" %
              (p["index"], p["offset"], p["offset"], p["sectors"], p["type"]))
    print("selected offset=%#x cluster=%d bytes_per_sector=%d sectors_per_cluster=%d" %
          (fs.offset, fs.cluster_size, fs.bytes_per_sector, fs.sectors_per_cluster))
    print("entries:")
    for e in fs.walk(include_deleted=args.deleted, start_cluster=args.cluster):
        kind = "D" if e.is_dir else "F"
        if e.deleted:
            kind = kind.lower()
        print("  %s %10d %s" % (kind, e.size, e.path))
    return 0


def cmd_sd_extract(args):
    fs = FAT32(args.image, args.partition)
    n = fs.extract(args.outdir, include_deleted=args.deleted,
                   recover_deleted=args.recover_deleted, start_cluster=args.cluster)
    print("extracted %d files" % n)
    return 0


def build_parser():
    p = argparse.ArgumentParser(description=__doc__)
    sub = p.add_subparsers(dest="cmd", required=True)

    q = sub.add_parser("info")
    q.add_argument("dat")
    q.set_defaults(func=cmd_info)

    q = sub.add_parser("verify")
    q.add_argument("dat")
    q.set_defaults(func=cmd_verify)

    q = sub.add_parser("list")
    q.add_argument("dat")
    q.set_defaults(func=cmd_list)

    q = sub.add_parser("modules")
    q.add_argument("dat")
    q.set_defaults(func=cmd_modules)

    q = sub.add_parser("extract")
    q.add_argument("dat")
    q.add_argument("outdir")
    q.set_defaults(func=cmd_extract)

    q = sub.add_parser("replace")
    q.add_argument("dat")
    q.add_argument("name")
    q.add_argument("file")
    q.add_argument("-o", "--output")
    q.set_defaults(func=cmd_replace)

    q = sub.add_parser("add")
    q.add_argument("dat")
    q.add_argument("name")
    q.add_argument("file")
    q.add_argument("-o", "--output")
    q.set_defaults(func=cmd_add)

    q = sub.add_parser("patch-crc")
    q.add_argument("dat")
    q.add_argument("-o", "--output")
    q.set_defaults(func=cmd_patch_crc)

    q = sub.add_parser("sd-info")
    q.add_argument("image")
    q.add_argument("-p", "--partition", type=int)
    q.add_argument("--deleted", action="store_true")
    q.add_argument("--cluster", type=int)
    q.set_defaults(func=cmd_sd_info)

    q = sub.add_parser("sd-extract")
    q.add_argument("image")
    q.add_argument("outdir")
    q.add_argument("-p", "--partition", type=int)
    q.add_argument("--deleted", action="store_true")
    q.add_argument("--recover-deleted", action="store_true")
    q.add_argument("--cluster", type=int)
    q.set_defaults(func=cmd_sd_extract)
    return p


def main(argv=None):
    p = build_parser()
    args = p.parse_args(argv)
    try:
        return args.func(args)
    except (DatError, OSError) as e:
        print("error: %s" % e, file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
