import struct, sys
from capstone import *

def scan(modpath, modbase, ranges):
    mod = open(modpath,'rb').read(); n=len(mod)
    md = Cs(CS_ARCH_SH, CS_MODE_SH4 | CS_MODE_LITTLE_ENDIAN)
    for label, lo, hi in ranges:
        print(f'\n########## {label} target range {lo:08x}..{hi:08x} ##########')
        hits=[]
        for off in range(0, n-2, 2):
            w = struct.unpack_from('<H', mod, off)[0]
            pc = modbase+off; tgt=None
            if (w & 0xF000)==0xD000:
                tgt=((pc+4)&~3)+(w&0xFF)*4
            elif (w & 0xFF00)==0xC700:
                tgt=((pc+4)&~3)+(w&0xFF)*4
            if tgt is not None and lo<=tgt<hi:
                hits.append((pc,w,tgt))
        print(f'  {len(hits)} refs')
        for pc,w,tgt in hits[:10]:
            start=max(0,(pc-modbase)-64)
            print(f'  --- ref {pc:08x} word {w:04x} -> {tgt:08x} ---')
            for ins in md.disasm(mod[start:(pc-modbase)+8], modbase+start):
                mark=' <==' if ins.address==pc else ''
                print(f'    {ins.address:08x}: {ins.mnemonic:8s} {ins.op_str}{mark}')

scan(r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\mods_rg\coredll.dll', 0x96777000, [
    ('GAVN_ENABLE_OSCHG', 0x9677c2ac, 0x9677c2c0),
    ('EB.DAT block', 0x96789518, 0x96789540),
])
