import sys, struct

class BW:
    def __init__(self): self.bits=[]
    def w(self, v, n):
        for i in range(n-1,-1,-1): self.bits.append((v>>i)&1)
    def ws(self, v, n):
        if v<0: v+=(1<<n)
        self.w(v,n)
    def bytes(self):
        while len(self.bits)%8: self.bits.append(0)
        out=bytearray()
        for i in range(0,len(self.bits),8):
            b=0
            for j in range(8): b=(b<<1)|self.bits[i+j]
            out.append(b)
        return bytes(out)

def rect(w,h):
    bw=BW(); bw.w(15,5)
    for v in (0,w*20,0,h*20): bw.ws(v,15)
    return bw.bytes()

def push(items):
    body=b''
    for t,v in items:
        if t=='s': body+=b'\x00'+v.encode('latin1')+b'\x00'
        elif t=='i': body+=b'\x07'+struct.pack('<i',int(v))
        elif t=='b': body+=b'\x05'+bytes([1 if v else 0])
    return b'\x96'+struct.pack('<H',len(body))+body

def trace(s): return b'\x26'+s.encode('latin1')+b'\x00'
def doaction(code): return struct.pack('<H',(12<<6)|0x3F)+struct.pack('<I',len(code))+code

G=b'\x1c'; S=b'\x4f'; C=b'\x52'; P=b'\x17'

order=sys.argv[3] if len(sys.argv)>3 else 'B'
code=b''
code+=trace('START')
if order=='A':
    code+=push([('s','_root')])+G
    code+=push([('s','createTextField'),('s','dbg'),('i',100),('i',0),('i',0),('i',480),('i',272),('i',6)])+C+P
elif order=='B':
    code+=push([('s','_root')])+G
    code+=push([('s','createTextField'),('i',6),('s','dbg'),('i',100),('i',0),('i',0),('i',480),('i',272)])+C+P
else:
    code+=push([('s','_root')])+G
    code+=push([('s','createTextField')])+push([('i',6),('s','dbg'),('i',100),('i',0),('i',0),('i',480),('i',272)])+C+P
code+=trace('CREATED')
code+=push([('s','_root.dbg')])+G+push([('s','background'),('b',1)])+S
code+=push([('s','_root.dbg')])+G+push([('s','backgroundColor'),('i',0xFF0000)])+S
code+=trace('DONE')

body=bytearray()
body+=b'FWS'+bytes([8])+b'\x00\x00\x00\x00'
body+=rect(480,272)
body+=b'\x00\x18'
body+=struct.pack('<H',1)
body+=doaction(code)
body+=b'\x40\x00'
body+=b'\x00\x00'
struct.pack_into('<I',body,4,len(body))
open(sys.argv[2],'wb').write(body)
print("wrote",sys.argv[2],len(body),"order",order)
