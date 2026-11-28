import struct, sys
from capstone import *

dat = r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\usb\original\RG.DAT'
modpath = r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\mods_rg\RG_PRO.exe'
modbase = 0x967a1000

d = open(dat,'rb').read()
base = struct.unpack_from('<I', d, 0x08)[0]
img = d[512:]
mod = open(modpath,'rb').read()
print('base', hex(base), 'modlen', len(mod), 'modbase', hex(modbase))

for mode_name, mode in [('LE', CS_MODE_LITTLE_ENDIAN), ('BE', CS_MODE_BIG_ENDIAN)]:
    try:
        md = Cs(CS_ARCH_SH, CS_MODE_SH4 | mode)
        print(f'--- first 48 bytes {mode_name} ---')
        for ins in md.disasm(mod[:48], modbase):
            print(f'  {ins.address:08x}: {ins.mnemonic:8s} {ins.op_str}')
    except Exception as e:
        print(mode_name, 'err', e)

def all_str(s):
    out=[]; i=0
    while True:
        j=img.find(s,i)
        if j<0: break
        out.append(j); i=j+1
    return out

targets = [b'gavn_version.dat', b'EB.DAT', b'MM.DAT', b'SS.DAT', b'EBXXXXXX.DAT', b'RGXXXXXX.DAT', b'snapshot_mainos.dat', b'OSCHG/Request', b'ceconfig.h']
str_vas = {}
for s in targets:
    offs = all_str(s)
    vas = [base+o for o in offs]
    str_vas[s]=vas
    print(f'{s.decode():20s} img_offs={offs} VAs={[hex(v) for v in vas]}')

md = Cs(CS_ARCH_SH, CS_MODE_SH4 | CS_MODE_LITTLE_ENDIAN)
print('\n=== literal references inside RG_PRO.exe ===')
for s, vas in str_vas.items():
    for va in vas:
        if not (modbase <= va < modbase+len(mod)):
            continue
        pat = struct.pack('<I', va)
        idx=0; hits=[]
        while True:
            i=mod.find(pat, idx)
            if i<0: break
            hits.append(i); idx=i+1
        if not hits: continue
        print(f'\n### {s.decode()} va={va:08x} refs at module offs {hits}')
        for h in hits[:4]:
            start=max(0,h-200)
            print(f'--- ref off {h} (VA {modbase+h:08x}) ---')
            for ins in md.disasm(mod[start:h+16], modbase+start):
                mark='  <== lit' if ins.address==modbase+h else ''
                print(f'  {ins.address:08x}: {ins.mnemonic:8s} {ins.op_str}{mark}')
