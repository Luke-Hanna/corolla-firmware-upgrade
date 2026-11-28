import struct, sys
from capstone import *

def scan(modpath, modbase, strvas, maxrefs=6, win=48):
    mod = open(modpath,'rb').read()
    n = len(mod)
    md = Cs(CS_ARCH_SH, CS_MODE_SH4 | CS_MODE_LITTLE_ENDIAN)
    # precompute pc-relative load targets -> source offset
    loads = {}
    for off in range(0, n-2, 2):
        w = struct.unpack_from('<H', mod, off)[0]
        pc = modbase + off
        tgt = None
        if (w & 0xF000) == 0xD000:
            tgt = ((pc+4) & ~3) + (w & 0xFF)*4
        elif (w & 0xFF00) == 0xC700:
            tgt = ((pc+4) & ~3) + (w & 0xFF)*4
        if tgt is not None:
            loads.setdefault(tgt, []).append(off)
    for name, sva in strvas:
        print(f'\n######## {name} @ {sva:08x} ########')
        # find pool literals equal to string va
        pat = struct.pack('<I', sva)
        idx=0; poffs=[]
        while True:
            i = mod.find(pat, idx)
            if i < 0: break
            poffs.append(i); idx=i+1
        if not poffs:
            print('  (no literal pool entry pointing directly at string)')
        for p in poffs:
            pva = modbase + p
            users = loads.get(pva, [])
            print(f'  pool@ {pva:08x} used by {[hex(modbase+u) for u in users]}')
            for u in users[:maxrefs]:
                start = max(0, u-win)
                print(f'   --- code around {modbase+u:08x} ---')
                for ins in md.disasm(mod[start:u+12], modbase+start):
                    mark = '  <== pool load' if ins.address==modbase+u else ''
                    print(f'     {ins.address:08x}: {ins.mnemonic:8s} {ins.op_str}{mark}')

scan(r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\mods_rg\coredll.dll', 0x96777000, [
    ('EB.DAT', 0x96789518),
    ('EBXXXXXX.DAT', 0x96789520),
    ('RG.DAT', 0x96789530),
    ('RGXXXXXX.DAT', 0x96789538),
])
