import importlib.util, struct, os

g = r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
spec = importlib.util.spec_from_file_location('gavn', g + r'\usb\gavn.py')
gavn = importlib.util.module_from_spec(spec); spec.loader.exec_module(gavn)

# gavn_version.dat: product(14) + 3 pad + ver 51.04.99 + date 2012-12-31 + time 23:59 + 7 pad
ver = bytes.fromhex('3131472d41564e5f4342555f4441000000510499121231235900000000000000')
assert len(ver) == 32, len(ver)
open(g + r'\gavn_version_v2.dat', 'wb').write(ver)
print('version file:', ver.hex())

d = gavn.Dat(g + r'\MM_banner.DAT')
before = bytes(d.raw[0x26:0x2C])
d.replace('gavn_version.dat', ver)
d.raw[0x26:0x2C] = bytes([0x08, 0x08, 0x12, 0x12, 0x31, 0x23])
d.stored_crc = gavn.sparse_crc(bytes(d.img))
struct.pack_into('<I', d.raw, 4, d.stored_crc)
out = g + r'\MM_v2.DAT'
d.save(out)
print('header version before:', before.hex(), '-> after:', bytes(d.raw[0x26:0x2C]).hex())
print('wrote', out, 'size', len(d.raw), 'crc', hex(d.stored_crc))
