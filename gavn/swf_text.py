import sys, struct, collections

class BR:
    def __init__(self, data, pos=0):
        self.d = data; self.byte = pos; self.bit = 0
    def align(self):
        if self.bit: self.byte += 1; self.bit = 0
    def u(self, n):
        v = 0
        for _ in range(n):
            if self.byte >= len(self.d): return v
            b = (self.d[self.byte] >> (7 - self.bit)) & 1
            v = (v << 1) | b
            self.bit += 1
            if self.bit == 8: self.bit = 0; self.byte += 1
        return v
    def s(self, n):
        v = self.u(n)
        if n and (v & (1 << (n - 1))): v -= (1 << n)
        return v

def read_rect(br):
    nb = br.u(5)
    xmin = br.s(nb); xmax = br.s(nb); ymin = br.s(nb); ymax = br.s(nb)
    br.align()
    return (xmin, xmax, ymin, ymax)

def read_matrix(br):
    hs = br.u(1)
    if hs:
        ns = br.u(5); br.s(ns); br.s(ns)
    hr = br.u(1)
    if hr:
        nr = br.u(5); br.s(nr); br.s(nr)
    nt = br.u(5); br.s(nt); br.s(nt)
    br.align()

def cstr(d, p):
    e = d.find(b'\x00', p)
    if e < 0: e = len(d)
    return d[p:e], e + 1

def parse(path):
    d = open(path, 'rb').read()
    assert d[:3] == b'FWS', d[:3]
    flen = struct.unpack('<I', d[4:8])[0]
    br = BR(d, 8)
    rect = read_rect(br)
    br.u(16); br.u(16)
    br.align()
    pos = br.byte
    tags = []
    while pos + 2 <= len(d):
        code_len = struct.unpack('<H', d[pos:pos+2])[0]; pos += 2
        code = code_len >> 6; length = code_len & 0x3F
        if length == 0x3F:
            length = struct.unpack('<I', d[pos:pos+4])[0]; pos += 4
        body = d[pos:pos+length]
        tags.append((code, pos, body))
        pos += length
        if code == 0: break
    return d, flen, tags

def do_edittext(body):
    cid = struct.unpack('<H', body[0:2])[0]
    br = BR(body, 2)
    read_rect(br)
    flags = struct.unpack('<H', body[br.byte:br.byte+2])[0]; br.byte += 2
    if flags & 0x0001: br.byte += 4
    if flags & 0x0002: _, br.byte = cstr(body, br.byte)
    if flags & 0x0004: br.byte += 4
    if flags & 0x0008: br.byte += 2
    if flags & 0x0010: br.byte += 6
    var, p = cstr(body, br.byte)
    rest = body[p:]
    txt = rest.split(b'\x00')[0] if rest else b''
    return cid, flags, var, txt

def do_font(body, wide_codes):
    cid = struct.unpack('<H', body[0:2])[0]
    flags = body[2]
    lang = body[3]
    namelen = body[4]
    p = 5
    name = body[p:p+namelen]; p += namelen
    numglyphs = struct.unpack('<H', body[p:p+2])[0]; p += 2
    has_layout = flags & 0x80
    wide_offsets = flags & 0x08
    wide_codes_flag = flags & 0x04
    codetable_offset = None
    if has_layout:
        codetable_offset = struct.unpack('<H', body[p:p+2])[0]; p += 2
    offs = []
    for _ in range(numglyphs):
        if wide_offsets:
            offs.append(struct.unpack('<I', body[p:p+4])[0]); p += 4
        else:
            offs.append(struct.unpack('<H', body[p:p+2])[0]); p += 2
    codetable = []
    if has_layout and codetable_offset:
        q = p
        for _ in range(numglyphs):
            if wide_codes_flag:
                codetable.append(struct.unpack('<H', body[q:q+2])[0]); q += 2
            else:
                codetable.append(body[q]); q += 1
    return cid, name, numglyphs, flags, codetable

def do_text(body, fontmaps):
    cid = struct.unpack('<H', body[0:2])[0]
    br = BR(body, 2)
    read_rect(br)
    read_matrix(br)
    gbits = body[br.byte]; abits = body[br.byte+1]; br.byte += 2
    fontid = None
    out = []
    while br.byte < len(body):
        flags = body[br.byte]; br.byte += 1
        if flags == 0: break
        if flags & 0x01:
            fontid = struct.unpack('<H', body[br.byte:br.byte+2])[0]; br.byte += 2
        if flags & 0x02: br.byte += 4
        if flags & 0x04: br.byte += 2
        if flags & 0x08: br.byte += 2
        n = body[br.byte]; br.byte += 1
        glyphs = []
        for _ in range(n):
            g = br.u(gbits); br.u(abits)
            glyphs.append(g)
        br.align()
        cmap = fontmaps.get(fontid, {})
        s = ''.join(chr(cmap.get(g, 0x3f)) if 32 <= cmap.get(g, 0) < 0x3000 else '?' for g in glyphs)
        out.append((fontid, s, glyphs))
    return cid, out

def main(path):
    d, flen, tags = parse(path)
    hist = collections.Counter(c for c,_,_ in tags)
    print("file len", len(d), "header len", flen, "tags", len(tags))
    print("tag codes:", dict(sorted(hist.items())))
    fontmaps = {}
    fonts = []
    for code, pos, body in tags:
        if code in (48, 75):
            wide = (code == 75)
            try:
                cid, name, ng, flags, ct = do_font(body, wide)
                if ct:
                    fontmaps[cid] = {i: c for i, c in enumerate(ct) if c}
                fonts.append((cid, name, ng, flags, len(ct)))
            except Exception as e:
                pass
    print("\nFONTS (cid, name, nglyphs, flags, codetable_len):")
    for f in fonts: print("  ", f)
    print("\nDEFINEEDITTEXT:")
    n_et = 0
    for code, pos, body in tags:
        if code == 37:
            try:
                cid, flags, var, txt = do_edittext(body)
                if txt or var:
                    print("   cid=%d flags=0x%04x var=%r text=%r" % (cid, flags, var, txt))
                    n_et += 1
            except Exception as e:
                print("   err", e)
    print("   total with text/var:", n_et)
    print("\nDEFINETEXT (decoded):")
    n_dt = 0
    for code, pos, body in tags:
        if code == 11:
            try:
                cid, recs = do_text(body, fontmaps)
                joined = ' | '.join(r[1] for r in recs)
                if joined.strip('?'):
                    print("   cid=%d: %r" % (cid, joined))
                    n_dt += 1
            except Exception as e:
                print("   err", e)
    print("   total decoded:", n_dt)

if __name__ == '__main__':
    main(sys.argv[1])
