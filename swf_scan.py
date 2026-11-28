import re,struct,zlib
p=r'F:\MM.DAT'
d=open(p,'rb').read()
def swf_at(off):
    tag=d[off:off+3]
    if tag not in (b'FWS',b'CWS',b'ZWS'): return None
    ver=d[off+3]
    ln=struct.unpack('<I',d[off+4:off+8])[0]
    return tag,ver,ln
for m in re.finditer(b'FWS|CWS|ZWS',d):
    off=m.start()
    r=swf_at(off)
    if not r: continue
    tag,ver,ln=r
    # only report plausible (len>100k)
    if ln>100000:
        print('SWF @%d tag=%s ver=%d len=%d'%(off,tag.decode(),ver,ln))
# Also list all occurrences with plausible headers
print('--- all plausible ---')
cnt=0
for m in re.finditer(b'(FWS|CWS|ZWS)',d):
    off=m.start(); r=swf_at(off)
    if r and 1000<r[2]<200000000:
        cnt+=1
        print('@%d %s v%d len=%d'%(off,r[0].decode(),r[1],r[2]))
print('plausible count',cnt)
