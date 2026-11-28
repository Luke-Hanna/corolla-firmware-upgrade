import re,glob,os
G=r'orig/scripts'
defs={}
for fp in glob.glob(os.path.join(G,'**','*.as'),recursive=True):
    try: t=open(fp,encoding='utf-8',errors='replace').read()
    except: continue
    for m in re.finditer(r'var\s+(BID_\w+)\s*=\s*"([^"]*)"',t):
        defs[m.group(1)]=m.group(2)
print('BID count',len(defs))
for k in sorted(defs):
    print('%-28s %s'%(k,defs[k]))
