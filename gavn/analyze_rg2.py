import struct
from capstone import *

modpath = r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\mods_rg\RG_PRO.exe'
modbase = 0x967a1000
mod = open(modpath,'rb').read()
n = len(mod)

print('=== data region dump 0x967abe80..0x967ac0a0 ===')
lo, hi = 0x967abe80, 0x967ac0a0
for va in range(lo, hi, 16):
    off = va - modbase
    chunk = mod[off:off+16]
    hx = ' '.join(f'{b:02x}' for b in chunk)
    asc = ''.join(chr(b) if 32<=b<127 else '.' for b in chunk)
    print(f'{va:08x}: {hx:48s} {asc}')

print('\n=== data region as 32-bit LE pointers/values 0x967abe80..0x967ac0a0 ===')
for va in range(lo, hi, 4):
    off = va - modbase
    if off+4 > n: break
    v = struct.unpack_from('<I', mod, off)[0]
    tag = ''
    if 0x96700000 <= v < 0x96800000: tag = ' <-- ptr'
    if 32 <= (v & 0xff) < 127: tag += ' ascii'
    print(f'{va:08x}: {v:08x}{tag}')

# scan code for PC-relative loads whose target lands in data region
print('\n=== PC-relative loads targeting 0x967abe00..0x967ac200 ===')
target_lo, target_hi = 0x967abe00, 0x967ac200
md = Cs(CS_ARCH_SH, CS_MODE_SH4 | CS_MODE_LITTLE_ENDIAN)
hits = []
for off in range(0, min(n, 46000), 2):
    word = struct.unpack_from('<H', mod, off)[0]
    pc = modbase + off
    tgt = None
    if (word & 0xF000) == 0xD000:  # mov.l @(disp,PC),Rn
        disp = word & 0xFF
        tgt = ((pc + 4) & ~3) + disp*4
    elif (word & 0xFF00) == 0xC700:  # mova @(disp,PC),R0
        disp = word & 0xFF
        tgt = ((pc + 4) & ~3) + disp*4
    if tgt is not None and target_lo <= tgt < target_hi:
        hits.append((pc, word, tgt))

for pc, word, tgt in hits:
    print(f'\n--- code at {pc:08x} (word {word:04x}) -> target {tgt:08x} ---')
    start = max(0, (pc - modbase) - 40)
    for ins in md.disasm(mod[start:(pc - modbase)+8], modbase+start):
        mark = '  <== ref' if ins.address == pc else ''
        print(f'  {ins.address:08x}: {ins.mnemonic:8s} {ins.op_str}{mark}')
