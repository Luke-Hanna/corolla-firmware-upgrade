import sys
off=3645702144
path=r'\\.\PhysicalDrive3'
try:
    f=open(path,'rb',buffering=0)
except Exception as e:
    print('OPEN FAIL',repr(e)); sys.exit(1)
try:
    f.seek(off); b=f.read(2048)
except Exception as e:
    print('SEEK/READ FAIL',repr(e)); sys.exit(1)
finally:
    f.close()
print('len',len(b))
for i in range(0,len(b),16):
    c=b[i:i+16]
    print('%04X  %-47s  %s'%(i,' '.join('%02X'%x for x in c),''.join(chr(x) if 32<=x<127 else '.' for x in c)))
