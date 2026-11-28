import sys, struct
d=open(sys.argv[1],'rb').read(); body=d[8:]
bitpos=0
def rb(n):
    global bitpos
    v=0
    for _ in range(n):
        b=(body[bitpos>>3]>>(7-(bitpos&7)))&1; v=(v<<1)|b; bitpos+=1
    return v
nb=rb(5); rb(nb); rb(nb); rb(nb); rb(nb)
if bitpos%8: bitpos+=8-(bitpos%8)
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
    hs=br.bit()
    if hs: nb2=br.bits(5); br.sbits(nb2); br.sbits(nb2)
    hr=br.bit()
    if hr: nb2=br.bits(5); br.sbits(nb2); br.sbits(nb2)
    nt=br.bits(5); br.sbits(nt); br.sbits(nt)
    br.align()
    return (br.p+7)//8

def parse_cx(data):
    br=BR(data)
    ha=br.bit(); hm=br.bit(); nb2=br.bits(4)
    if hm:
        for _ in range(4): br.sbits(nb2)
    if ha:
        for _ in range(4): br.sbits(nb2)
    br.align()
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
        q=0
        if code==26:
            flags=data[0]; q=1
            depth=struct.unpack('<H',data[q:q+2])[0]; q+=2
            if flags&0x02: q+=2
            if flags&0x04: q+=parse_matrix(data[q:])
            if flags&0x08: q+=parse_cx(data[q:])
            if flags&0x10: q+=2
            name=None
            if flags&0x20:
                e=data.index(b'\x00',q); name=data[q:e].decode('latin-1')
            if frame<=3 or (name and 'Mult' in name):
                print(f"frame {frame} PO2 depth={depth} char={'Y' if flags&0x02 else '-'} name={name}")
        else:
            # PlaceObject3 - just try to get name roughly
            flags1=data[0]; flags2=data[1]; q=2
            depth=struct.unpack('<H',data[q:q+2])[0]; q+=2
            if flags2&0x10: # hasClassName
                e=data.index(b'\x00',q); q=e+1
            if flags1&0x02: q+=2
            if flags1&0x08: q+=parse_matrix(data[q:])
            if flags1&0x10: q+=parse_cx(data[q:])
            if flags1&0x04: q+=2
            name=None
            if flags1&0x40:
                e=data.index(b'\x00',q); name=data[q:e].decode('latin-1')
            if frame<=3 or (name and 'Mult' in name):
                print(f"frame {frame} PO3 depth={depth} name={name}")
    p+=ln
