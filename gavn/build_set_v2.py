import importlib.util, struct

g = r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
spec = importlib.util.spec_from_file_location('gavn', g + r'\usb\gavn.py')
gavn = importlib.util.module_from_spec(spec); spec.loader.exec_module(gavn)

for name in ['EB', 'RG', 'SS']:
    d = gavn.Dat(g + '\\usb\\original\\%s.DAT' % name)
    before = bytes(d.raw[0x26:0x2C])
    d.raw[0x26:0x2C] = bytes([0x08, 0x08, 0x12, 0x12, 0x31, 0x23])
    d.stored_crc = gavn.sparse_crc(bytes(d.img))
    struct.pack_into('<I', d.raw, 4, d.stored_crc)
    out = g + '\\%s_v2.DAT' % name
    d.save(out)
    print('%s header %s -> %s  size %d crc %#010x' % (name, before.hex(), bytes(d.raw[0x26:0x2C]).hex(), len(d.raw), d.stored_crc))
