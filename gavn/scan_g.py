import re
p=r'\\.\G:'
f=open(p,'rb',buffering=0)
sigs=[b'FujitsuTEN',b'nIaM',b'pAnS',b'tObE',b'sOgR',b'FWS',b'CWS',b'ZWS',b'Contents_10GAVN',b'gavn_version']
found={s:[] for s in sigs}
off=0
CH=64*1024
prev=b''
while True:
    try:
        b=f.read(CH)
    except OSError as e:
        print('read stopped at',off,repr(e)); break
    if not b: break
    buf=prev+b
    base=off-len(prev)
    for s in sigs:
        for m in re.finditer(re.escape(s),buf):
            found[s].append(base+m.start())
    prev=b[-64:]
    off+=len(b)
f.close()
print('partition bytes read',off)
for s,ls in found.items():
    print('%-16r count=%d first=%s'%(s,len(ls),ls[:12]))
f=open(p,'rb',buffering=0); f.seek(0x1e0); t=f.read(0x120); f.close()
print('--- 0x1E0..0x300 ---')
for i in range(0,len(t),16):
    c=t[i:i+16]
    print('%04X  %-47s  %s'%(0x1e0+i,' '.join('%02X'%x for x in c),''.join(chr(x) if 32<=x<127 else '.' for x in c)))
