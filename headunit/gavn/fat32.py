"""Just enough FAT32 to find files on the update card and overwrite them in place.

The update card is an MBR disk; partition 1 is FAT32 (32 KiB clusters) holding
EB.DAT, MM.DAT, RG.DAT and SS.DAT. The head unit's loader appears to care
where those files physically sit, so updates never let a FAT driver reallocate
them: a DAT is replaced by writing the same number of bytes over its original,
contiguous clusters. Adding new files (the map atlas) is left to mtools.
"""

import os
import struct
from dataclasses import dataclass

PARTITION_TYPES = (0x0B, 0x0C)


@dataclass
class Entry:
    path: str
    first_cluster: int
    size: int
    is_dir: bool


class Fat32:
    def __init__(self, path):
        self.path = path
        with open(path, "rb") as f:
            mbr = f.read(512)
        self.offset = 0
        if mbr[510:512] == b"\x55\xaa":
            for i in range(4):
                e = mbr[446 + 16 * i: 462 + 16 * i]
                if e[4] in PARTITION_TYPES:
                    self.offset = struct.unpack_from("<I", e, 8)[0] * 512
                    break
        boot = self._read(self.offset, 512)
        bps = struct.unpack_from("<H", boot, 11)[0]
        spc = boot[13]
        reserved = struct.unpack_from("<H", boot, 14)[0]
        fats = boot[16]
        fat_sectors = struct.unpack_from("<I", boot, 36)[0]
        if bps == 0 or spc == 0 or fat_sectors == 0:
            raise ValueError("%s: no FAT32 file system found" % path)
        self.cluster_size = bps * spc
        self.root_cluster = struct.unpack_from("<I", boot, 44)[0]
        self.fat = self._read(self.offset + reserved * bps, fat_sectors * bps)
        self.data_offset = self.offset + (reserved + fats * fat_sectors) * bps

    def _read(self, off, n):
        with open(self.path, "rb") as f:
            f.seek(off)
            data = f.read(n)
        if len(data) != n:
            raise ValueError("short read at %#x" % off)
        return data

    def chain(self, cluster):
        out, seen = [], set()
        while 2 <= cluster < 0x0FFFFFF8 and cluster not in seen:
            out.append(cluster)
            seen.add(cluster)
            cluster = struct.unpack_from("<I", self.fat, cluster * 4)[0] & 0x0FFFFFFF
        return out

    def cluster_offset(self, cluster):
        return self.data_offset + (cluster - 2) * self.cluster_size

    def _dir(self, cluster, prefix):
        raw = b"".join(self._read(self.cluster_offset(c), self.cluster_size)
                       for c in self.chain(cluster))
        lfn = {}
        for i in range(0, len(raw), 32):
            e = raw[i:i + 32]
            if e[0] == 0:
                break
            if e[11] == 0x0F:                       # long-name fragment
                seq = e[0] & 0x1F
                lfn[seq] = (e[1:11] + e[14:26] + e[28:32]).decode("utf-16le", "ignore").split("\0")[0]
                continue
            if e[0] == 0xE5 or e[11] & 0x08:        # deleted, volume label
                lfn = {}
                continue
            short = e[0:8].decode("latin1").rstrip()
            ext = e[8:11].decode("latin1").rstrip()
            name = "".join(lfn[k] for k in sorted(lfn)) or (short + ("." + ext if ext else ""))
            lfn = {}
            if name in (".", ".."):
                continue
            first = struct.unpack_from("<H", e, 26)[0] | struct.unpack_from("<H", e, 20)[0] << 16
            yield Entry(prefix + name, first, struct.unpack_from("<I", e, 28)[0], bool(e[11] & 0x10))

    def walk(self):
        stack = [(self.root_cluster, "")]
        while stack:
            cluster, prefix = stack.pop()
            for e in self._dir(cluster, prefix):
                yield e
                if e.is_dir and e.first_cluster >= 2:
                    stack.append((e.first_cluster, e.path + "/"))

    def find(self, path):
        for e in self.walk():
            if e.path.upper() == path.upper():
                return e
        raise FileNotFoundError("%s: no %s on the card" % (self.path, path))

    def read(self, path) -> bytes:
        e = self.find(path)
        data = b"".join(self._read(self.cluster_offset(c), self.cluster_size)
                        for c in self.chain(e.first_cluster))
        return data[:e.size]

    def overwrite_in_place(self, path, data: bytes):
        """Write `data` over an existing file's clusters. Same size, contiguous only."""
        e = self.find(path)
        if len(data) != e.size:
            raise ValueError("%s: size would change (%d -> %d)" % (path, e.size, len(data)))
        chain = self.chain(e.first_cluster)
        if chain != list(range(e.first_cluster, e.first_cluster + len(chain))):
            raise ValueError("%s is fragmented; refusing to write in place" % path)
        with open(self.path, "r+b") as f:
            f.seek(self.cluster_offset(e.first_cluster))
            f.write(data)
            f.flush()
            os.fsync(f.fileno())
