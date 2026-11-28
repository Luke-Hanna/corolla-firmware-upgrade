import struct
from capstone import *

modpath = r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\mods_eb\nk.exe'
base = 0x88000000
mod = open(modpath,'rb').read(); n=len(mod)
md = Cs(CS_ARCH_SH, CS_MODE_SH4 | CS_MODE_LITTLE_ENDIAN)

# build map: target -> list of (src offset) for pc-relative loads
loads = {}
for off in range(0, n-2, 2):
    w = struct.unpack_from('<H', mod, off)[0]
    pc = base+off; tgt=None
    if (w & 0xF000)==0xD000: tgt=((pc+4)&~3)+(w&0xFF)*4
    elif (w & 0xFF00)==0xC700: tgt=((pc+4)&~3)+(w&0xFF)*4
    if tgt is not None:
        loads.setdefault(tgt, []).append(off)

def show(label, sva, win=140):
    print(f'\n######## {label} str@{sva:08x} ########')
    pat = struct.pack('<I', sva)
    idx=0
    while True:
        p = mod.find(pat, idx)
        if p<0: break
        idx=p+1
        pva = base+p
        users = loads.get(pva, [])
        print(f'  pool@{pva:08x} users={[hex(base+u) for u in users]}')
        for u in users[:3]:
            start=max(0,u-win)
            for ins in md.disasm(mod[start:u+14], base+start):
                mark=' <== pool load' if ins.address==base+u else ''
                print(f'    {ins.address:08x}: {ins.mnemonic:8s} {ins.op_str}{mark}')

show('gavn_version.dat', 0x88001860)
show('Serial Version UP Ver.01.08', 0x880018d0)
show('Switch 1 on', 0x8800270c)
show('tObEsOgR', 0x88001858)
