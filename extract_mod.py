import sys, struct, os

def load(path):
    d = open(path,'rb').read()
    return d

def image(d):
    return d[512:]

def romhdr_off(d):
    base = struct.unpack_from('<I', d, 0x08)[0]
    va = struct.unpack_from('<I', d, 512+0x44)[0]
    return base, va - base

def modules(d):
    base, roff = romhdr_off(d)
    img = image(d)
    nummods = struct.unpack_from('<I', img, roff+0x10)[0]
    out = []
    for i in range(nummods):
        e = struct.unpack_from('<8I', img, roff+84+i*32)
        size = e[3]; name_ptr = e[4]; data_ptr = e[7]
        noff = name_ptr - base
        name = img[noff:img.find(b'\x00', noff)].decode('latin1', 'replace')
        doff = data_ptr - base
        out.append((name, doff, size, data_ptr))
    return out

dat = sys.argv[1]
outdir = sys.argv[2]
os.makedirs(outdir, exist_ok=True)
d = load(dat)
img = image(d)
for name, doff, size, va in modules(d):
    data = img[doff:doff+size]
    safe = name.replace('\\','_').replace('/','_')
    p = os.path.join(outdir, safe)
    open(p,'wb').write(data)
    head = data[:32]
    kind = 'MZ' if data[:2]==b'MZ' else ('compressed' if data[:2]==b'\x00\x00' or data[:1]==b'\x00' else data[:2].hex())
    print(f"{name:16s} va={va:08x} size={size:7d} off={doff:7d} head={head[:8].hex()} {kind}")
