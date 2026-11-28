import re
d1=open(r'orig/scripts/frame_1/DoAction.as',encoding='utf-8',errors='replace').read()
d5=open(r'orig/scripts/frame_1/DoAction_5.as',encoding='utf-8',errors='replace').read()
d4=open(r'orig/scripts/frame_1/DoAction_4.as',encoding='utf-8',errors='replace').read()
print('BID_VOI defs:')
for m in re.finditer(r'var\s+(BID_VOI_\w+)\s*=\s*"([^"]*)"',d1+d4+d5):
    print(' ',m.group(1),'=',m.group(2))
print('MFExt.command samples:')
seen=[]
for m in re.finditer(r'MFExt\.command\(([^)]*)\)',d5+d4):
    a=m.group(1).strip()
    if a not in seen:
        seen.append(a)
for a in seen[:30]:
    print(' ',a)
print('total distinct:',len(seen))
