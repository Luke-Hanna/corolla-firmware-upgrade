import sys, struct, zlib

def sparse_crc(data):
    crc = 0xFFFFFFFF
    for i in range(0, len(data), 0x1000):
        chunk = data[i:i+4]
        if len(chunk) < 4:
            chunk += b'\x00' * (4 - len(chunk))
        crc = zlib.crc32(chunk, crc)
    return crc ^ 0xFFFFFFFF

def bump_header(path, new_version=None):
    d = bytearray(open(path, 'rb').read())
    # header version bytes at 0x26-0x2B (6 bytes)
    if new_version is None:
        # increment last byte
        d[0x2B] = (d[0x2B] + 1) & 0xFF
    else:
        for i, b in enumerate(new_version):
            d[0x26+i] = b
    # recalc sparse_crc at 0x04
    img = d[512:]
    crc = sparse_crc(img)
    struct.pack_into('<I', d, 0x04, crc)
    open(path, 'wb').write(d)
    print(f"bumped {path} version -> {d[0x26:0x2C].hex()}, crc={crc:08x}")

# bump all four DATs on F:
for f in ['EB.DAT', 'MM.DAT', 'RG.DAT', 'SS.DAT']:
    p = f'F:\\{f}'
    bump_header(p)

# write our banner MM to F:
import shutil
shutil.copy(r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\MM_banner.DAT', r'F:\MM.DAT')
print("wrote MM_banner.DAT to F:\\MM.DAT")