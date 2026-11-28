p=r'\\.\G:'
f=open(p,'rb',buffering=0)
# read from 0 and slice table area
f.seek(0); h=f.read(0x1000)
print('--- 0x1E0..0x300 ---')
for i in range(0x1e0,0x300,16):
    c=h[i:i+16]
    print('%04X  %-47s  %s'%(i,' '.join('%02X'%x for x in c),''.join(chr(x) if 32<=x<127 else '.' for x in c)))
f.close()
# scan whole partition for non-FF density
f=open(p,'rb',buffering=0)
off=0; CH=64*1024; chunks=[]
while True:
    try: b=f.read(CH)
    except OSError: break
    if not b: break
    non=len(b)-b.count(0xFF)
    if non>16:
        chunks.append((off,non,len(b)))
    off+=len(b)
f.close()
print('total bytes',off,'nonFF chunks',len(chunks))
for c in chunks[:60]:
    print('  off=%d nonFF=%d/%d'%c)
