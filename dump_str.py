import sys, re
g = r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
def strings(path, minlen=4):
    d = open(path,'rb').read()
    for m in re.finditer(rb'[\x20-\x7e]{%d,}' % minlen, d):
        print(f'{m.start():7d} {m.group().decode("latin1")}')
for mod, name in [(g+r'\mods_rg\nk.exe','NK'), (g+r'\mods_rg\coredll.dll','COREDLL'), (g+r'\mods_rg\RG_PRO.exe','RG_PRO')]:
    print(f'\n===== {name} strings =====')
    strings(mod)
