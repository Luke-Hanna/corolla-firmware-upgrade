import re
p=r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\usb\original\RG.DAT'
d=open(p,'rb').read()
def win(a,b):
    print('===== %d..%d ====='%(a,b))
    for m in re.finditer(rb'[ -~]{4,}',d[a:b]):
        print('%9d  %s'%(a+m.start(),m.group().decode('latin1')))
for a,b in [(22800,24200),(39000,40600),(80500,82500),(561500,564200),(703500,705600)]:
    win(a,b)
print('===== keyword strings =====')
kw=re.compile(r'(?i)(ver|upd|date|sd|card|dat|same|old|new|diff|cmp|check|flash|boot|recover|snapshot|readyguard|oschg|error|fail|ok)')
seen=set();c=0
for m in re.finditer(rb'[ -~]{5,}',d):
    t=m.group().decode('latin1')
    if kw.search(t) and t not in seen:
        seen.add(t);c+=1
        print('%9d  %s'%(m.start(),t[:120]))
        if c>260: break
