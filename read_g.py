import sys
p=r'\\.\G:'
f=open(p,'rb',buffering=0)
b=f.read(4096)
f.close()
print('len',len(b))
for i in range(0,len(b),16):
    c=b[i:i+16]
    print('%04X  %-47s  %s'%(i,' '.join('%02X'%x for x in c),''.join(chr(x) if 32<=x<127 else '.' for x in c)))
