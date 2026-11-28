import re
d5=open(r'orig/scripts/frame_1/DoAction_5.as',encoding='utf-8',errors='replace').read()
d1=open(r'orig/scripts/frame_1/DoAction.as',encoding='utf-8',errors='replace').read()
const={}
for m in re.finditer(r'var\s+(DRW_DSPBAS_\w+|STR_FRAME_\w+|N_MODE_\w+)\s*=\s*"([^"]*)"',d1):
    const[m.group(1)]=m.group(2)
i=d5.find('switch(STUP_COM_DSPBAS)')
seg=d5[i:i+30000]
cases=re.findall(r'case\s+(DRW_DSPBAS_\w+)\s*:(.*?)break;',seg,re.S)
rows=[]
for name,body in cases:
    sf=re.search(r'strMainFrame\s*=\s*(STR_FRAME_\w+)',body)
    nm=re.search(r'nCurrentMode\s*=\s*(N_MODE_\w+)',body)
    dv=const.get(name,'?')
    sfv=const.get(sf.group(1),sf.group(1)) if sf else ''
    nmv=nm.group(1) if nm else ''
    rows.append((dv,name,sfv,nmv))
print('cases',len(rows))
for r in rows:
    print('%-4s %-22s %-30s %s'%(r[0],r[1],r[2],r[3]))
