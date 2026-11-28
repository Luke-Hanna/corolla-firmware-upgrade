import re
d=open(r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\usb\original\MM.DAT','rb').read()
def strings_around(off, before=400, after=1200):
    s=max(0,off-before); e=min(len(d),off+after)
    buf=d[s:e]
    print('===== around %d ====='%off)
    for m in re.finditer(rb'[ -~]{4,}',buf):
        print('%9d  %s'%(s+m.start(), m.group().decode('latin1')))
for off in [19271865,19441262,19926731,9302061,9350419]:
    strings_around(off)
print('===== keyword strings =====')
kw=re.compile(rb'(?i)(\.dat|verup|version|update|updata|mainos|snapshot|eboot|sd.?card|signature|checksum|install|program load|flash|upgrade|ipl)')
seen=set()
for m in re.finditer(rb'[ -~]{5,}',d):
    t=m.group().decode('latin1')
    if kw.search(t) and t not in seen:
        seen.add(t)
        print('%9d  %s'%(m.start(),t[:140]))
        if len(seen)>200: break
