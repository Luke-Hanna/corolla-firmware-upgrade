import os,re
files=['EB.DAT','MM.DAT','RG.DAT','SS.DAT']
sigs=[b'FWS',b'CWS',b'ZWS',b'\x1f\x8b',b'PK\x03\x04',b'\x78\x9c',b'\x78\xda',b'Contents_10GAVN',b'.swf',b'SWF',b'ustar']
for f in files:
    p='F:\\'+f
    d=open(p,'rb').read()
    print('====',f,len(d),'====')
    for s in sigs:
        idx=d.find(s)
        cnt=d.count(s)
        print('  %-18r first=%s count=%d'%(s,idx,cnt))
    # printable ascii runs >= 8
    runs=re.findall(rb'[ -~]{8,}',d)
    seen=[]
    for r in runs:
        t=r.decode('latin-1')
        if any(k in t for k in ['swf','SWF','AVN','GAVN','Contents','Version','version','BOOT','Main','map','MAP']):
            if t not in seen:
                seen.append(t)
    print('  interesting strings (%d):'%len(seen))
    for t in seen[:40]:
        print('    ',t[:120])
