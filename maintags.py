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
frame=1; n=len(body)
per={}; total=0; doactions={}
while p+2<=n:
    cl=struct.unpack('<H',body[p:p+2])[0]; p+=2
    code=cl>>6; ln=cl&0x3F
    if ln==0x3F: ln=struct.unpack('<I',body[p:p+4])[0]; p+=4
    if code==1: frame+=1
    elif code in (26,70):
        total+=1; per[frame]=per.get(frame,0)+1
    elif code==12: doactions[frame]=doactions.get(frame,0)+1
    p+=ln
print("main-timeline frames:",frame-1,"total top-level PlaceObject2/3:",total)
print("frames with placements:",len(per))
for f in sorted(per)[:40]:
    print(f"  frame {f}: {per[f]} placements, {doactions.get(f,0)} DoAction")
print("frames with DoAction (first 40):", sorted(doactions)[:40])
