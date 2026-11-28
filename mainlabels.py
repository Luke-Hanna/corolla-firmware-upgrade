import sys, struct
d=open(sys.argv[1],'rb').read()
# header
assert d[0:3]==b'FWS'
body=d[8:]
bitpos=0
def rb(n):
    global bitpos
    v=0
    for _ in range(n):
        byte=body[bitpos>>3]; b=(byte>>(7-(bitpos&7)))&1; v=(v<<1)|b; bitpos+=1
    return v
nbits=rb(5); rb(nbits); rb(nbits); rb(nbits); rb(nbits)
if bitpos%8: bitpos+=8-(bitpos%8)
p=bitpos//8
fps=struct.unpack('<H',body[p:p+2])[0]/256.0
nframes=struct.unpack('<H',body[p+2:p+4])[0]
p+=4
frame=0
labels=[]
sprite=0
n=len(body)
while p+2<=n:
    code_len=struct.unpack('<H',body[p:p+2])[0]; p+=2
    code=code_len>>6; ln=code_len&0x3F
    if ln==0x3F:
        ln=struct.unpack('<I',body[p:p+4])[0]; p+=4
    data=body[p:p+ln]
    if code==1: # ShowFrame
        frame+=1
    elif code==43: # FrameLabel (top-level only since we don't recurse)
        name=data.split(b'\x00',1)[0].decode('latin-1')
        labels.append((frame,name))
    elif code==39: # DefineSprite - skip body (do not recurse)
        pass
    p+=ln
print("fps",fps,"nframes",nframes)
print("main-timeline frame labels (count=%d):"%len(labels))
for fr,nm in labels:
    print(f"  frame {fr}: {nm!r}")
