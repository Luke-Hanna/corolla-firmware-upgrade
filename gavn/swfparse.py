import sys, struct, zlib
def parse(path):
    d=open(path,'rb').read()
    sig=d[0:3].decode(); ver=d[3]; flen=struct.unpack('<I',d[4:8])[0]
    body=d[8:]
    if sig=='CWS': body=zlib.decompress(body)
    elif sig=='ZWS': body=None
    if body is None:
        print(path,"LZMA compressed, skipping"); return
    # RECT
    bitpos=0
    def readbits(n):
        nonlocal bitpos
        val=0
        for _ in range(n):
            byte=body[bitpos>>3]; bit=(byte>>(7-(bitpos&7)))&1; val=(val<<1)|bit; bitpos+=1
        return val
    nbits=readbits(5)
    xmin=readbits(nbits); xmax=readbits(nbits); ymin=readbits(nbits); ymax=readbits(nbits)
    # signed
    def s(v): 
        return v-(1<<nbits) if v>=(1<<(nbits-1)) else v
    xmin,xmax,ymin,ymax=s(xmin),s(xmax),s(ymin),s(ymax)
    # advance to byte boundary
    if bitpos%8: bitpos+=8-(bitpos%8)
    p=bitpos//8
    fps=struct.unpack('<H',body[p:p+2])[0]/256.0
    frames=struct.unpack('<H',body[p+2:p+4])[0]
    print(f"{path}")
    print(f"  sig={sig} ver={ver} declaredLen={flen} actualLen={len(d)}")
    print(f"  stage: xmin={xmin/20} xmax={xmax/20} ymin={ymin/20} ymax={ymax/20} -> {abs(xmax-xmin)/20} x {abs(ymax-ymin)/20} px (twips/20)")
    print(f"  fps={fps} frames={frames}")
for p in sys.argv[1:]:
    parse(p)
