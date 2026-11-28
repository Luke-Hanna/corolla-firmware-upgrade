import os
w=r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\usb'
for n in ['EB','MM','RG','SS']:
    a=open(os.path.join(w,'original',n+'.DAT'),'rb').read(0x30)
    b=open(os.path.join(w,'DATs',n+'.DAT'),'rb').read(0x30)
    print('====',n,'====')
    print('  orig',a.hex(' '))
    print('  mod ',b.hex(' '))
    diffs=[i for i in range(len(a)) if a[i]!=b[i]]
    print('  diff offsets',[hex(i) for i in diffs])
print('==== gavn_version.dat ====')
v=open(os.path.join(w,'gavn_version.dat'),'rb').read()
print(len(v),v.hex(' '))
print(repr(v))
