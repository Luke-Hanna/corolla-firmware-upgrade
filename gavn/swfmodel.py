import sys, struct

def read_swf(path):
    d = open(path, 'rb').read()
    assert d[0:3] in (b'FWS', b'CWS', b'ZWS')
    body = d[8:]
    if d[0:3] == b'CWS':
        import zlib
        body = zlib.decompress(body)
    # parse RECT to find tag start
    bitpos = 0
    def rb(n):
        nonlocal bitpos
        v = 0
        for _ in range(n):
            b = (body[bitpos >> 3] >> (7 - (bitpos & 7))) & 1
            v = (v << 1) | b
            bitpos += 1
        return v
    nb = rb(5)
    for _ in range(4):
        rb(nb)
    if bitpos % 8:
        bitpos += 8 - (bitpos % 8)
    p = bitpos // 8 + 4  # skip framerate(2)+framecount(2)
    return body, p

class BitReader:
    def __init__(self, data, pos):
        self.d = data; self.bit = pos * 8
    def rb(self, n):
        v = 0
        for _ in range(n):
            b = (self.d[self.bit >> 3] >> (7 - (self.bit & 7))) & 1
            v = (v << 1) | b
            self.bit += 1
        return v
    def sbits(self, n):
        v = self.rb(n)
        if n and (v & (1 << (n - 1))):
            v -= (1 << n)
        return v
    def align(self):
        if self.bit % 8:
            self.bit += 8 - (self.bit % 8)
    def bytepos(self):
        return self.bit // 8

def skip_matrix(data, pos):
    br = BitReader(data, pos)
    if br.rb(1):
        n = br.rb(5); br.sbits(n); br.sbits(n)
    if br.rb(1):
        n = br.rb(5); br.sbits(n); br.sbits(n)
    n = br.rb(5); br.sbits(n); br.sbits(n)
    br.align()
    return br.bytepos()

def skip_cxform(data, pos):
    br = BitReader(data, pos)
    has_add = br.rb(1); has_mult = br.rb(1); n = br.rb(4)
    if has_mult:
        for _ in range(4): br.sbits(n)
    if has_add:
        for _ in range(4): br.sbits(n)
    br.align()
    return br.bytepos()

def parse_place2(data):
    # data is tag payload
    flags = data[0]; p = 1
    depth = struct.unpack('<H', data[p:p+2])[0]; p += 2
    charid = None; name = None
    if flags & 0x02:  # HasCharacter
        charid = struct.unpack('<H', data[p:p+2])[0]; p += 2
    if flags & 0x04:  # HasMatrix
        p = skip_matrix(data, p)
    if flags & 0x08:  # HasColorTransform
        p = skip_cxform(data, p)
    if flags & 0x10:  # HasRatio
        p += 2
    if flags & 0x20:  # HasName
        end = data.index(0, p)
        name = data[p:end].decode('latin-1')
        p = end + 1
    return depth, charid, name

def parse_taglist(data, start, end, out, sprite_id):
    p = start
    frame = 1
    info = out.setdefault(sprite_id, {'labels': {}, 'place': [], 'doaction': {}, 'nframes': 0})
    while p + 2 <= end:
        cl = struct.unpack('<H', data[p:p+2])[0]; p += 2
        code = cl >> 6; ln = cl & 0x3F
        if ln == 0x3F:
            ln = struct.unpack('<I', data[p:p+4])[0]; p += 4
        payload = data[p:p+ln]
        if code == 1:  # ShowFrame
            frame += 1
        elif code == 43:  # FrameLabel
            nm = payload.split(b'\x00', 1)[0].decode('latin-1')
            info['labels'][frame] = nm
        elif code == 26:  # PlaceObject2
            try:
                depth, charid, name = parse_place2(payload)
                info['place'].append((frame, name, charid, depth))
            except Exception as e:
                info['place'].append((frame, '<err:%s>' % e, None, None))
        elif code == 70:  # PlaceObject3
            info['place'].append((frame, '<place3>', None, None))
        elif code == 12:  # DoAction
            info['doaction'][frame] = info['doaction'].get(frame, 0) + 1
        elif code == 39:  # DefineSprite
            sid = struct.unpack('<H', payload[0:2])[0]
            fcount = struct.unpack('<H', payload[2:4])[0]
            sub = out.setdefault(sid, {'labels': {}, 'place': [], 'doaction': {}, 'nframes': 0})
            sub['nframes'] = fcount
            # nested tags start at payload offset 4, within same data buffer
            parse_taglist(data, p + 4, p + ln, out, sid)
        p += ln
    info['nframes'] = max(info['nframes'], frame - 1)

def main():
    body, start = read_swf(sys.argv[1])
    out = {}
    parse_taglist(body, start, len(body), out, 0)
    main = out[0]
    print("MAIN nframes=%d labels=%d placements=%d" % (main['nframes'], len(main['labels']), len(main['place'])))
    # print label->frame and placements on that frame and next
    lbls = sorted(main['labels'].items())
    place_by_frame = {}
    for (fr, nm, cid, dp) in main['place']:
        place_by_frame.setdefault(fr, []).append((nm, cid))
    for fr, nm in lbls:
        p_here = place_by_frame.get(fr, [])
        print("  label %-28r frame=%3d  here=%s" % (nm, fr, p_here))
    print("\nTotal sprites parsed:", len(out))
    print("=== MAIN frame-1 placements ===")
    for (nm, cid) in place_by_frame.get(1, []):
        print("   frame1: name=%r charid=%s" % (nm, cid))
    # Dump a target sprite by name if provided
    if len(sys.argv) > 2:
        target = sys.argv[2]
        tcid = None
        for (fr, nm, cid, dp) in main['place']:
            if nm == target:
                tcid = cid
        print("\n=== sprite %r charid=%s ===" % (target, tcid))
        if tcid in out:
            sp = out[tcid]
            print("nframes=%d labels=%s" % (sp['nframes'], sp['labels']))
            byf = {}
            for (fr, nm, cid, dp) in sp['place']:
                byf.setdefault(fr, []).append((nm, cid))
            for fr in sorted(byf):
                print("  frame %d: %s  doaction=%s" % (fr, byf[fr], sp['doaction'].get(fr)))
        else:
            print("sprite charid not found in parse")

if __name__ == '__main__':
    main()
