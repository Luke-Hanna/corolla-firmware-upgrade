import sys, struct

def push_items(items):
    body = b''
    for t, v in items:
        if t == 's':
            body += b'\x00' + v.encode('latin1') + b'\x00'
        elif t == 'i':
            body += b'\x07' + struct.pack('<i', int(v))
        elif t == 'b':
            body += b'\x05' + bytes([1 if v else 0])
    return b'\x96' + struct.pack('<H', len(body)) + body

GETVAR = b'\x1c'; SETMEMBER = b'\x4f'; CALLMETHOD = b'\x52'; POP = b'\x17'

order = sys.argv[3] if len(sys.argv) > 3 else 'argsfirst'
args = [('s','createTextField'),('s','dbg'),('i',100),('i',0),('i',0),('i',480),('i',272)]
if order == 'countfirst':
    seq = [('s','_root')]  # placeholder replaced below
    code = push_items([('s','_root')]) + GETVAR
    code += push_items([('s','createTextField'),('i',6)] + args[1:]) + CALLMETHOD + POP
else:
    code = push_items([('s','_root')]) + GETVAR
    code += push_items(args + [('i',6)]) + CALLMETHOD + POP
code += push_items([('s','_root.dbg')]) + GETVAR + push_items([('s','background'),('b',1)]) + SETMEMBER
code += push_items([('s','_root.dbg')]) + GETVAR + push_items([('s','backgroundColor'),('i',0xFF0000)]) + SETMEMBER

tag = struct.pack('<H', (12<<6)|0x3F) + struct.pack('<I', len(code)) + code

def parse_tags(d):
    pos=8; bitpos=pos*8
    def ub(n):
        nonlocal bitpos
        v=0
        for _ in range(n):
            byte=d[bitpos>>3]; v=(v<<1)|((byte>>(7-(bitpos&7)))&1); bitpos+=1
        return v
    nb=ub(5)
    for _ in range(4): ub(nb)
    bitpos=(bitpos+7)&~7; pos=bitpos>>3; pos+=4
    out=[]
    while pos+2<=len(d):
        cl=struct.unpack('<H',d[pos:pos+2])[0]; hdr=pos; pos+=2
        c=cl>>6; ln=cl&0x3F
        if ln==0x3F: ln=struct.unpack('<I',d[pos:pos+4])[0]; pos+=4
        out.append((c,hdr,pos,ln)); pos+=ln
        if c==0: break
    return out

inp,outp=sys.argv[1],sys.argv[2]
d=open(inp,'rb').read(); tags=parse_tags(d)
sf=[h for c,h,_,_ in tags if c==1]
idx=int(sys.argv[4]) if len(sys.argv)>4 else 1
target=sf[idx-1]
new=bytearray(); new+=d[:8]; new+=d[8:target]; new+=tag; new+=d[target:]
struct.pack_into('<I',new,4,len(new))
open(outp,'wb').write(new)
print("order",order,"frames",len(sf),"insert before frame",idx,"at",target,"->",len(new))
