import zlib,struct,binascii
files=['EB.DAT','MM.DAT','RG.DAT','SS.DAT']
for f in files:
    d=open('F:\\'+f,'rb').read()
    hdr=d[:512]; pay=d[512:]
    fld=hdr[4:8]
    le=struct.unpack('<I',fld)[0]; be=struct.unpack('>I',fld)[0]
    f8=struct.unpack('<I',hdr[8:12])[0]
    ln=struct.unpack('<I',hdr[12:16])[0]
    print('====',f,'size',len(d),'field4 LE=%08X BE=%08X f8=%08X len=%d'%(le,be,f8,ln))
    cands={}
    cands['crc32_pay']=zlib.crc32(pay)&0xffffffff
    cands['adler_pay']=zlib.adler32(pay)&0xffffffff
    zeroed=bytearray(d); zeroed[4:8]=b'\0\0\0\0'
    cands['crc32_whole_z']=zlib.crc32(bytes(zeroed))&0xffffffff
    cands['adler_whole_z']=zlib.adler32(bytes(zeroed))&0xffffffff
    cands['sum32_pay']=sum(struct.unpack('<%dI'%(len(pay)//4),pay[:len(pay)//4*4]))&0xffffffff
    cands['sum8_pay']=sum(pay)&0xffffffff
    cands['sum16_pay']=sum(struct.unpack('<%dH'%(len(pay)//2),pay[:len(pay)//2*2]))&0xffffffff
    for k,v in cands.items():
        mark=''
        if v==le: mark=' <== LE'
        if v==be: mark=' <== BE'
        print('   %-16s %08X%s'%(k,v,mark))
