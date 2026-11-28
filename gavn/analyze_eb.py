import struct, re, os
from capstone import *

p = r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\mods_eb\nk.exe'
print('exists', os.path.exists(p), 'size', os.path.getsize(p) if os.path.exists(p) else None)
if not os.path.exists(p):
    raise SystemExit
d = open(p,'rb').read()
base = 0x88000000
print('first 16:', d[:16].hex())

for mode_name, mode in [('LE', CS_MODE_LITTLE_ENDIAN), ('BE', CS_MODE_BIG_ENDIAN)]:
    md = Cs(CS_ARCH_SH, CS_MODE_SH4 | mode)
    print(f'--- first 32 bytes {mode_name} ---')
    try:
        for ins in md.disasm(d[:32], base):
            print(f'  {ins.address:08x}: {ins.mnemonic:8s} {ins.op_str}')
    except Exception as e:
        print('err', e)

print('\n=== ASCII strings (>=6) ===')
for m in re.finditer(rb'[\x20-\x7e]{6,}', d):
    print(f'{m.start():7d} (va {base+m.start():08x}) {m.group().decode("latin1")}')
