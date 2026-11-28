import re,collections,os
g=r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
o=open(os.path.join(g,r'usb\Contents_10GAVN.swf'),'rb').read()
m=open(os.path.join(g,r'usb\Contents_10GAVN_mod.swf'),'rb').read()
def strs(d):
    return collections.Counter(x.decode('latin1') for x in re.findall(rb'[ -~]{3,}',d))
so,sm=strs(o),strs(m)
def human(s):
    if '_' in s: return False
    if not re.search(r'[A-Za-z]',s): return False
    if re.fullmatch(r'[a-z][A-Za-z0-9]*',s): return False   # camelCase identifiers
    if re.fullmatch(r'[A-Z_0-9]+',s): return False
    return True
print('--- human-looking ONLY in MOD ---')
for s,c in (sm-so).most_common(400):
    if human(s): print(repr(s),c)
print('--- human-looking ONLY in ORIG ---')
for s,c in (so-sm).most_common(400):
    if human(s): print(repr(s),c)
