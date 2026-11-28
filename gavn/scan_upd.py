import re,os
w=r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\usb\original'
kw=re.compile(r'(?i)(update|version|verup|upgrade|sd.?card|\.dat|flash|crc|checksum|verify|signature|install|mainos|snapshot|eboot|readyguard|program|boot|recovery|invalid|corrupt|error|fail|retry|insert)')
for n in ['EB','RG','SS','MM']:
    d=open(os.path.join(w,n+'.DAT'),'rb').read()
    print('#####',n,len(d),'#####')
    seen=set(); c=0
    for m in re.finditer(rb'[ -~]{6,}',d):
        t=m.group().decode('latin1')
        if kw.search(t) and t not in seen:
            seen.add(t); c+=1
            print('%9d  %s'%(m.start(),t[:130]))
            if c>=140: break
