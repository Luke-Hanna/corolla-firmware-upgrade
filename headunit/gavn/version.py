"""Release stamps: what makes the unit accept a card as a newer program.

Two places carry a version, and a package must keep all four DATs consistent:

1. DAT header bytes 0x26..0x2A: version (2 bytes BCD, "0828" -> shown as
   "51.0828" on the Software Version screen) and build date (YY MM DD, BCD).
   The unit offers the update only when this version is newer than the
   installed one.

2. `gavn_version.dat`, a 32-byte ROM file inside MM.DAT and RG.DAT:

       0x00 16  product, b"11G-AVN_CBU_DA\\0\\0"
       0x10  2  00 51
       0x12  2  version, BCD (04 82 = 4.82)
       0x14  3  date, BCD YY MM DD
       0x17  2  time, BCD HH MM
       0x19  7  unchanged

Every field is BCD. A non-BCD value (for example 08 0A) is accepted for
loading but never committed: the unit then loads the program from the card on
every start and refuses to run without it. Release() validates this.
"""

import re
from dataclasses import dataclass

PRODUCT = b"11G-AVN_CBU_DA\0\0"
HEADER_VERSION = 0x26
HEADER_DATE = 0x28


def bcd(n: int) -> int:
    if not 0 <= n <= 99:
        raise ValueError("%d does not fit one BCD byte" % n)
    return (n // 10) << 4 | (n % 10)


@dataclass(frozen=True)
class Release:
    header: str     # "0829": what the unit shows as 51.0829
    program: str    # "4.83": gavn_version.dat version
    date: str       # "2026-12-20"
    time: str       # "12:00"

    def __post_init__(self):
        if not re.fullmatch(r"\d{4}", self.header):
            raise ValueError("header version must be four digits, e.g. 0829")
        if not re.fullmatch(r"\d{1,2}\.\d{2}", self.program):
            raise ValueError("program version must look like 4.83")
        if not re.fullmatch(r"20\d\d-\d\d-\d\d", self.date):
            raise ValueError("date must be YYYY-MM-DD")
        if not re.fullmatch(r"\d\d:\d\d", self.time):
            raise ValueError("time must be HH:MM")

    def header_bytes(self) -> bytes:
        return bytes([bcd(int(self.header[:2])), bcd(int(self.header[2:]))])

    def program_bytes(self) -> bytes:
        major, minor = self.program.split(".")
        return bytes([bcd(int(major)), bcd(int(minor))])

    def date_bytes(self) -> bytes:
        y, m, d = self.date.split("-")
        return bytes([bcd(int(y) - 2000), bcd(int(m)), bcd(int(d))])

    def time_bytes(self) -> bytes:
        h, m = self.time.split(":")
        return bytes([bcd(int(h)), bcd(int(m))])


def stamp(dat, release: Release):
    """Apply a release stamp to one DAT (header, and gavn_version.dat if present)."""
    dat.raw[HEADER_VERSION:HEADER_VERSION + 2] = release.header_bytes()
    dat.raw[HEADER_DATE:HEADER_DATE + 3] = release.date_bytes()
    if dat.romhdr_off is not None and any(f.name == "gavn_version.dat" for f in dat.files()):
        ver = bytearray(dat.read_file("gavn_version.dat"))
        if len(ver) != 32 or bytes(ver[:16]) != PRODUCT:
            raise ValueError("unexpected gavn_version.dat in %s: %s" % (dat.kind, ver.hex()))
        ver[0x12:0x14] = release.program_bytes()
        ver[0x14:0x17] = release.date_bytes()
        ver[0x17:0x19] = release.time_bytes()
        dat.replace_file("gavn_version.dat", bytes(ver))
    dat.refresh_crc()


def program_version(dat):
    """gavn_version.dat's version as "4.82", or None."""
    try:
        v = dat.read_file("gavn_version.dat")
    except Exception:
        return None
    return "%x.%02x" % (v[0x12], v[0x13])
