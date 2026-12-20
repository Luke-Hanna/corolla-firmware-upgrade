"""The DAT header checksum.

It is a standard reflected CRC-32 (polynomial 0xEDB88320, init and final XOR
0xFFFFFFFF), but computed only over the first 4 bytes of every 4096-byte block
of the image. A short final block is zero-padded to 4 bytes. Any change inside
the image that touches one of those sampled words changes the checksum; changes
elsewhere do not, but the tools recompute it after every edit anyway.
"""

import zlib

BLOCK = 0x1000


def sparse_crc(image: bytes) -> int:
    sample = bytearray()
    for off in range(0, len(image), BLOCK):
        word = bytes(image[off:off + 4])
        sample += word + b"\0" * (4 - len(word))
    return zlib.crc32(bytes(sample)) & 0xFFFFFFFF
