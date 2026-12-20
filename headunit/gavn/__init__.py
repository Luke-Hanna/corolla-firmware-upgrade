"""gavn: read, patch and repackage Fujitsu TEN GAVN head-unit firmware.

The 11G-AVN head unit (Windows CE 5.0 on a Renesas SH7724) updates itself from
an SD card that carries four firmware containers: EB.DAT, MM.DAT, RG.DAT and
SS.DAT. This package understands those containers well enough to swap the Flash
UI inside MM.DAT, stamp a newer version on the whole set, and write the result
back into a copy of the card image without moving anything.

Standard library only. See docs/head-unit.md for the formats.
"""

from .crc import sparse_crc
from .dat import Dat, DatError, RomFile, Module
from .fat32 import Fat32
from .version import Release

__all__ = ["sparse_crc", "Dat", "DatError", "RomFile", "Module", "Fat32", "Release"]
