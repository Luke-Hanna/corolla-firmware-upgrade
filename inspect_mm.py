import re
p=r'F:\MM.DAT'
d=open(p,'rb').read()
def dump(off,n=320):
    s=d[off:off+n]
    print('--- @%d ---'%off)
    for i in range(0,len(s),16):
        chunk=s[i:i+16]
        hx=' '.join('%02X'%b for b in chunk)
        asc=''.join(chr(b) if 32<=b<127 else '.' for b in chunk)
        print('%08X  %-47s  %s'%(off+i,hx,asc))
for m in re.finditer(b'Contents_10GAVN',d):
    dump(m.start()-64,256)
print('=== B000FF/CAB/ROM/XIP ===')
for s in [b'B000FF',b'MSCF',b'ROM',b'XIP',b'CF00',b'ECEC']:
    print(s, d.find(s), d.count(s))
print('=== ustar headers ===')
for m in re.finditer(b'ustar',d):
    base=(m.start()-257)//512*512
    hdr=d[base:base+512]
    name=hdr[:100].split(b'\x00')[0]
    size=hdr[124:136]
    try: sz=int(size.split(b'\x00')[0].strip() or b'0',8)
    except: sz=-1
    print('ustar@%d block@%d name=%r size=%d'%(m.start(),base,name,sz))
