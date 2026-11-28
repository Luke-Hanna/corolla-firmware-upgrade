import struct
from capstone import *

modpath = r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\mods_eb\nk.exe'
base = 0x88000000
mod = open(modpath,'rb').read(); n=len(mod)
md = Cs(CS_ARCH_SH, CS_MODE_SH4 | CS_MODE_LITTLE_ENDIAN)

lo, hi = 0x88001800, 0x88001930
print(f'scanning for refs into {lo:08x}..{hi:08x}')
hits=[]
for off in range(0, n-2, 2):
    w = struct.unpack_from('<H', mod, off)[0]
    pc = base+off; tgt=None
    if (w & 0xF000)==0xD000: tgt=((pc+4)&~3)+(w&0xFF)*4
    elif (w & 0xFF00)==0xC700: tgt=((pc+4)&~3)+(w&0xFF)*4
    if tgt is not None and lo<=tgt<hi:
        hits.append((pc,w,tgt))
print(f'{len(hits)} refs')
for pc,w,tgt in hits:
    start=max(0,(pc-base)-96)
    print(f'\n--- ref {pc:08x} word {w:04x} -> {tgt:08x} ---')
    for ins in md.disasm(mod[start:(pc-base)+10], base+start):
        mark=' <==' if ins.address==pc else ''
        print(f'  {ins.address:08x}: {ins.mnemonic:8s} {ins.op_str}{mark}')
