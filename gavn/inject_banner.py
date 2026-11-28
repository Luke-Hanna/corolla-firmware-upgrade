import sys, struct

def push_items(items):
    body = b''
    for t, v in items:
        if t == 's':
            body += b'\x00' + v.encode('latin1') + b'\x00'
        elif t == 'i':
            body += b'\x07' + struct.pack('<i', int(v))
        elif t == 'd':
            body += b'\x06' + struct.pack('<d', float(v))
        elif t == 'b':
            body += b'\x05' + bytes([1 if v else 0])
    return b'\x96' + struct.pack('<H', len(body)) + body

GETVAR = b'\x1c'
SETMEMBER = b'\x4f'
CALLMETHOD = b'\x52'
POP = b'\x17'

BANNER = sys.argv[3] if len(sys.argv) > 3 else '>>> AI FIRMWARE MOD OK <<<'

code = b''
code += push_items([('s', '_root')]) + GETVAR
code += push_items([('s', 'createTextField'), ('s', 'bnr'), ('i', 99999),
                    ('i', 0), ('i', 0), ('i', 480), ('i', 40), ('i', 6)]) + CALLMETHOD + POP
code += push_items([('s', '_root.bnr')]) + GETVAR + push_items([('s', 'text'), ('s', BANNER)]) + SETMEMBER
code += push_items([('s', '_root.bnr')]) + GETVAR + push_items([('s', 'textColor'), ('i', 0x00FF00)]) + SETMEMBER
code += push_items([('s', '_root.bnr')]) + GETVAR + push_items([('s', 'size'), ('i', 20)]) + SETMEMBER
code += push_items([('s', '_root.bnr')]) + GETVAR + push_items([('s', 'background'), ('b', 1)]) + SETMEMBER
code += push_items([('s', '_root.bnr')]) + GETVAR + push_items([('s', 'backgroundColor'), ('i', 0x000000)]) + SETMEMBER

tag = struct.pack('<H', (12 << 6) | 0x3F) + struct.pack('<I', len(code)) + code

def parse_tags(d):
    pos = 8
    bitpos = pos * 8
    def ub(n):
        nonlocal bitpos
        v = 0
        for _ in range(n):
            byte = d[bitpos >> 3]
            v = (v << 1) | ((byte >> (7 - (bitpos & 7))) & 1)
            bitpos += 1
        return v
    nb = ub(5)
    for _ in range(4): ub(nb)
    bitpos = (bitpos + 7) & ~7
    pos = bitpos >> 3
    pos += 4
    out = []
    while pos + 2 <= len(d):
        cl = struct.unpack('<H', d[pos:pos+2])[0]
        hdr = pos
        pos += 2
        c = cl >> 6; ln = cl & 0x3F
        if ln == 0x3F:
            ln = struct.unpack('<I', d[pos:pos+4])[0]; pos += 4
        out.append((c, hdr, pos, ln))
        pos += ln
        if c == 0: break
    return out

inp, outp = sys.argv[1], sys.argv[2]
d = open(inp, 'rb').read()
tags = parse_tags(d)
first_sf = None
for c, hdr, body_off, ln in tags:
    if c == 1:
        first_sf = hdr
        break
assert first_sf is not None
new = bytearray()
new += d[:8]
new += d[8:first_sf]
new += tag
new += d[first_sf:]
struct.pack_into('<I', new, 4, len(new))
open(outp, 'wb').write(new)
print("injected", len(tag), "bytes at", first_sf, "->", len(new), "file", outp)
