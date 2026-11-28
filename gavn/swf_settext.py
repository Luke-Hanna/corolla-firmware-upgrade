import sys, struct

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
        cl = struct.unpack('<H', d[pos:pos+2])[0]; pos += 2
        code = cl >> 6; ln = cl & 0x3F
        if ln == 0x3F:
            ln = struct.unpack('<I', d[pos:pos+4])[0]; pos += 4
        out.append((code, pos, ln))
        pos += ln
        if code == 0: break
    return out

def parse_push(body, base):
    items = []
    p = 0
    while p < len(body):
        t = body[p]; p += 1
        if t == 0:
            e = body.find(b'\x00', p)
            if e < 0: e = len(body)
            items.append(('str', body[p:e], base + p)); p = e + 1
        elif t == 1:
            items.append(('float', struct.unpack('<f', body[p:p+4])[0], base+p)); p += 4
        elif t == 2:
            items.append(('null', None, base+p))
        elif t == 3:
            items.append(('undef', None, base+p))
        elif t == 4:
            items.append(('reg', body[p], base+p)); p += 1
        elif t == 5:
            items.append(('bool', body[p], base+p)); p += 1
        elif t == 6:
            items.append(('dbl', struct.unpack('<d', body[p:p+8])[0], base+p)); p += 8
        elif t == 7:
            items.append(('int', struct.unpack('<i', body[p:p+4])[0], base+p)); p += 4
        elif t == 8:
            items.append(('c8', body[p], base+p)); p += 1
        elif t == 9:
            items.append(('c16', struct.unpack('<H', body[p:p+2])[0], base+p)); p += 2
        else:
            break
    return items

def main(path):
    d = open(path, 'rb').read()
    tags = parse_tags(d)
    results = []
    for code, off, ln in tags:
        if code != 12:
            continue
        body = d[off:off+ln]
        p = 0
        recent = []
        while p < len(body):
            ac = body[p]
            if ac == 0:
                break
            if ac & 0x80:
                if p + 3 > len(body): break
                alen = struct.unpack('<H', body[p+1:p+3])[0]
                abody = body[p+3:p+3+alen]
                aoff = p + 3
                p += 3 + alen
            else:
                abody = b''; aoff = p; p += 1
            if ac == 0x96:
                for it in parse_push(abody, off + aoff):
                    recent.append(it)
                    if len(recent) > 8: recent.pop(0)
            elif ac == 0x4F:  # SetMember
                strs = [r for r in recent if r[0] == 'str']
                if len(strs) >= 2:
                    name = strs[-2]; val = strs[-1]
                    nm = name[1].decode('latin1')
                    vv = val[1].decode('latin1')
                    if any(k in nm.lower() for k in ('text', 'txt', 'title', 'display', 'name', 'label')):
                        results.append((nm, vv, val[2], name[2]))
                recent = []
            elif ac in (0x9F, 0x8C, 0x99, 0x9D):  # goto/ jump -> reset
                recent = []
    # dedupe by value
    seen = set()
    print("=== text-assignment string candidates (member <- value) ===")
    for nm, vv, voff, noff in results:
        if 3 <= len(vv) <= 40 and all(32 <= ord(c) < 127 for c in vv):
            key = (nm, vv)
            if key in seen: continue
            seen.add(key)
            print("off=%d  %r <- %r" % (voff, nm, vv))
    print("total:", len(seen))

if __name__ == '__main__':
    main(sys.argv[1])
