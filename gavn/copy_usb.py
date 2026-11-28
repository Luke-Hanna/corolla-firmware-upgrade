import os,shutil
v=r'\\?\Volume{bc1418e4-1060-11f1-827b-d237457d1da9}\\'
dst=r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\usb'
os.makedirs(dst,exist_ok=True)
for d in ['original','DATs']:
    os.makedirs(os.path.join(dst,d),exist_ok=True)
items=[
 ('original\\EB.DAT','original\\EB.DAT'),
 ('original\\MM.DAT','original\\MM.DAT'),
 ('original\\RG.DAT','original\\RG.DAT'),
 ('original\\SS.DAT','original\\SS.DAT'),
 ('DATs\\EB.DAT','DATs\\EB.DAT'),
 ('DATs\\MM.DAT','DATs\\MM.DAT'),
 ('DATs\\RG.DAT','DATs\\RG.DAT'),
 ('DATs\\SS.DAT','DATs\\SS.DAT'),
 ('swf\\Contents_10GAVN_mod.swf','Contents_10GAVN_mod.swf'),
 ('original-swf\\Contents_10GAVN.swf','Contents_10GAVN.swf'),
 ('original-swf\\gavn_version.dat','gavn_version.dat'),
 ('tools\\gavn.py','gavn.py'),
]
for src,d in items:
    s=v+src; t=os.path.join(dst,d)
    try:
        shutil.copyfile(s,t)
        print('%10d  %s'%(os.path.getsize(t),d))
    except Exception as e:
        print('FAIL',src,repr(e))
