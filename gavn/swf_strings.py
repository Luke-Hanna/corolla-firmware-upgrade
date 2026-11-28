import sys, struct, collections

def parse_tags(d):
    pos = 8
    # skip RECT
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
    pos += 4  # framerate + framecount
    out = []
    while pos + 2 <= len(d):
        cl = struct.unpack('<H', d[pos:pos+2])[0]; pos += 2
        code = cl >> 6; ln = cl & 0x3F
        if ln == 0x3F:
            ln = struct.unpack('<I', d[pos:pos+4])[0]; pos += 4
        out.append((code, pos, ln))
        pos += ln
        if code == 0: break
    return out

def cpool(body):
    # ActionConstantPool tag body: U16 count, then strings (null-terminated)
    n = struct.unpack('<H', body[:2])[0]
    p = 2; res = []
    for _ in range(n):
        e = body.find(b'\x00', p)
        if e < 0: e = len(body)
        res.append(body[p:e]); p = e + 1
    return res

def main(path):
    d = open(path, 'rb').read()
    tags = parse_tags(d)
    found = collections.OrderedDict()
    # ConstantPool tags (88) -> strings, offset = tag body start
    for code, off, ln in tags:
        if code == 88:
            try:
                for s in cpool(d[off:off+ln]):
                    if 3 <= len(s) <= 40 and all(32 <= b < 127 for b in s):
                        found.setdefault(s, []).append(off)
            except Exception:
                pass
    # inline ASCII scan for short runs
    print("=== ConstantPool printable strings (>=3, <=40) ===")
    for s, offs in found.items():
        print("%-40r offs=%s" % (s, offs[:4]))
    print("\n=== raw short ASCII runs in whole file (for Push literals) ===")
    i = 0; runs = []
    while i < len(d):
        if 32 <= d[i] < 127:
            j = i
            while j < len(d) and 32 <= d[j] < 127: j += 1
            if 4 <= (j-i) <= 40:
                runs.append((i, d[i:j]))
            i = j
        else:
            i += 1
    seen = set()
    for off, s in runs:
        if s not in seen:
            seen.add(s)
    print("total unique short runs:", len(seen))
    # print ones that look like labels
    kw = [b'AM',b'FM',b'Info',b'Version',b'Sound',b'Setting',b'Security',b'Bluetooth',b'Phone',b'USB',b'Opening',b'Update',b'Program',b'System',b'Adjust',b'Display',b'Audio',b'Mode',b'Select',b'Radio']
    for off, s in runs:
        if any(k.lower() in s.lower() for k in kw):
            print("%8d %r" % (off, s))

if __name__ == '__main__':
    main(sys.argv[1])
