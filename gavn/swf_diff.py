import re,collections,os
g=r'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
o=open(os.path.join(g,r'usb\original-swf\Contents_10GAVN.swf'),'rb').read() if os.path.exists(os.path.join(g,r'usb\original-swf\Contents_10GAVN.swf')) else open(os.path.join(g,r'usb\Contents_10GAVN.swf'),'rb').read()
m=open(os.path.join(g,r'usb\Contents_10GAVN_mod.swf'),'rb').read()
print('orig',len(o),'mod',len(m))
def strs(d):
    return collections.Counter(x.decode('latin1') for x in re.findall(rb'[ -~]{4,}',d))
so,sm=strs(o),strs(m)
print('--- only in MOD ---')
for s,c in (sm-so).most_common(80):
    print(repr(s[:160]),c)
print('--- only in ORIG ---')
for s,c in (so-sm).most_common(80):
    print(repr(s[:160]),c)
# common prefix/suffix
p=0
while p<min(len(o),len(m)) and o[p]==m[p]: p+=1
s=0
while s<min(len(o),len(m))-p and o[-1-s]==m[-1-s]: s+=1
print('common prefix',p,'suffix',s,'orig mid',len(o)-p-s,'mod mid',len(m)-p-s)
print('orig mid bytes',o[p:p+64].hex())
print('mod  mid bytes',m[p:p+64].hex())
