import sys, struct
fn=sys.argv[1]
d=open(fn,'rb').read(); body=d[8:]
# header rect
bitpos=0
def rb(n):
    global bitpos
    v=0
    for _ in range(n):
        b=(body[bitpos>>3]>>(7-(bitpos&7)))&1; v=(v<<1)|b; bitpos+=1
    return v
nb=rb(5); xmin=rb(nb); xmax=rb(nb); ymin=rb(nb); ymax=rb(nb)
if bitpos%8: bitpos+=8-(bitpos%8)
print('STAGE px', (xmax-xmin)/20.0, (ymax-ymin)/20.0, 'rect',xmin/20,ymin/20,xmax/20,ymax/20)
p=bitpos//8+4
n=len(body)

class BR:
    def __init__(s,d): s.d=d; s.p=0
    def bit(s):
        b=(s.d[s.p>>3]>>(7-(s.p&7)))&1; s.p+=1; return b
    def bits(s,k):
        v=0
        for _ in range(k): v=(v<<1)|s.bit()
        return v
    def sbits(s,k):
        v=s.bits(k)
        if k>0 and (v&(1<<(k-1))): v-=1<<k
        return v
    def align(s):
        if s.p%8: s.p+=8-(s.p%8)

def parse_matrix(data):
    br=BR(data)
    sx=sy=1.0; r0=r1=0.0; tx=ty=0.0
    hs=br.bit()
    if hs:
        nb2=br.bits(5); sx=br.sbits(nb2)/65536.0; sy=br.sbits(nb2)/65536.0
    hr=br.bit()
    if hr:
        nb2=br.bits(5); r0=br.sbits(nb2)/65536.0; r1=br.sbits(nb2)/65536.0
    nt=br.bits(5); tx=br.sbits(nt)/20.0; ty=br.sbits(nt)/20.0
    br.align()
    return (br.p+7)//8, tx, ty, sx, sy

def parse_cx(data):
    br=BR(data); br.bit(); br.bit(); nb2=br.bits(4); br.align()
    return (br.p+7)//8

frame=1
while p+2<=n:
    cl=struct.unpack('<H',body[p:p+2])[0]; p+=2
    code=cl>>6; ln=cl&0x3F
    if ln==0x3F: ln=struct.unpack('<I',body[p:p+4])[0]; p+=4
    data=body[p:p+ln]
    if code==1:
        frame+=1
    elif code in (26,70):
        flags=data[0]; q=1
        depth=struct.unpack('<H',data[q:q+2])[0]; q+=2
        charid=None
        if flags&0x02: charid=struct.unpack('<H',data[q:q+2])[0]; q+=2
        tx=ty=sx=sy=None
        if flags&0x04:
            used,tx,ty,sx,sy=parse_matrix(data[q:]); q+=used
        if flags&0x08: q+=parse_cx(data[q:])
        if flags&0x10: q+=2
        name=None
        if flags&0x20:
            e=data.index(b'\x00',q); name=data[q:e].decode('latin-1')
        if frame<=4:
            print('f%d depth=%d char=%s name=%s x=%s y=%s sx=%s sy=%s'%(frame,depth,charid,name,tx,ty,sx,sy))
    p+=ln
