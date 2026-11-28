import sys, struct

class BW:
    def __init__(self): self.bits=[]
    def w(self, v, n):
        for i in range(n-1, -1, -1): self.bits.append((v>>i)&1)
    def ws(self, v, n):
        if v < 0: v += (1<<n)
        self.w(v, n)
    def bytes(self):
        while len(self.bits) % 8: self.bits.append(0)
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

def push_items(items):
    body=b''
    for t,v in items:
        if t=='s': body+=b'\x00'+v.encode('latin1')+b'\x00'
        elif t=='i': body+=b'\x07'+struct.pack('<i',int(v))
        elif t=='b': body+=b'\x05'+bytes([1 if v else 0])
    return b'\x96'+struct.pack('<H',len(body))+body

def doaction(code):
    return struct.pack('<H',(12<<6)|0x3F)+struct.pack('<I',len(code))+code

GETVAR=b'\x1c'; SETMEMBER=b'\x4f'; CALLMETHOD=b'\x52'; POP=b'\x17'

mode=sys.argv[1]
if mode=='red':
    code=b''
    code+=push_items([('s','_root')])+GETVAR
    code+=push_items([('s','createTextField'),('s','dbg'),('i',100),('i',0),('i',0),('i',480),('i',272),('i',6)])+CALLMETHOD+POP
    code+=push_items([('s','_root.dbg')])+GETVAR+push_items([('s','background'),('b',1)])+SETMEMBER
    code+=push_items([('s','_root.dbg')])+GETVAR+push_items([('s','backgroundColor'),('i',0xFF0000)])+SETMEMBER
else:
    code=b''
    code+=push_items([('s','_root')])+GETVAR
    code+=push_items([('s','createTextField'),('s','bnr'),('i',100),('i',0),('i',0),('i',480),('i',40),('i',6)])+CALLMETHOD+POP
    code+=push_items([('s','_root.bnr')])+GETVAR+push_items([('s','text'),('s','>>> AI FIRMWARE MOD OK <<<')])+SETMEMBER
    code+=push_items([('s','_root.bnr')])+GETVAR+push_items([('s','textColor'),('i',0x00FF00)])+SETMEMBER
    code+=push_items([('s','_root.bnr')])+GETVAR+push_items([('s','size'),('i',20)])+SETMEMBER

body=bytearray()
body+=b'FWS'+bytes([8])+b'\x00\x00\x00\x00'
body+=rect(480,272)
body+=b'\x18\x00'  # 24 fps
body+=struct.pack('<H',1)  # 1 frame
body+=doaction(code)
body+=b'\x40\x00'  # ShowFrame
body+=b'\x00\x00'  # End
struct.pack_into('<I',body,4,len(body))
open(sys.argv[2],'wb').write(body)
print("wrote",sys.argv[2],len(body),"bytes mode",mode)
