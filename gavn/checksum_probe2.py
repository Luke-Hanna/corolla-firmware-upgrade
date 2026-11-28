import struct,zlib,hashlib
def crc16(data,poly,init,refin,refout,xorout):
    crc=init
    if refin:
        for b in data:
            crc^=b
            for _ in range(8): crc=(crc>>1)^(poly if crc&1 else 0)
    else:
        for b in data:
            crc^=b<<8
            for _ in range(8): crc=((crc<<1)^poly)&0xffff if crc&0x8000 else (crc<<1)&0xffff
    return crc^xorout
variants={
 'CCITT-FALSE':(0x1021,0xffff,False,False,0x0000),
 'XMODEM':(0x1021,0x0000,False,False,0x0000),
 'KERMIT':(0x1021,0x0000,True,True,0x0000),
 'X25':(0x1021,0xffff,True,True,0xffff),
 'MODBUS':(0x8005,0xffff,True,True,0x0000),
 'ARC':(0x8005,0x0000,True,True,0x0000),
 'USB':(0x8005,0xffff,True,True,0xffff),
}
for f in ['EB.DAT','MM.DAT','RG.DAT','SS.DAT']:
    d=open('F:'+chr(92)+f,'rb').read(); pay=d[512:]; hdr=d[:512]
    f4=struct.unpack('<I',d[4:8])[0]; f8=struct.unpack('<I',d[8:12])[0]; f8lo=f8&0xffff
    hz=bytearray(hdr); hz[4:8]=b'\0\0\0\0'
    print('====',f,'f4=%08X f8=%08X(lo=%04X)'%(f4,f8,f8lo))
    for name,(poly,init,ri,ro,xo) in variants.items():
        for label,buf in [('pay',pay),('hdrz',bytes(hz)),('hdr4+8',bytes(hz[:4]+hz[8:]))]:
            v=crc16(buf,poly,init,ri,ro,xo)
            if v==f8lo: print('   CRC16 %s %s = %04X <== f8lo'%(name,label,v))
    for label,buf in [('hdrz',bytes(hz)),('hdr4+8',bytes(hz[:4]+hz[8:])),('pay',pay)]:
        for algo in ['md5','sha1','sha256']:
            h=hashlib.new(algo,buf).digest()
            for nm,val in [('f',struct.unpack('<I',h[:4])[0]),('l',struct.unpack('<I',h[-4:])[0])]:
                if val==f4: print('   HASH %s %s %s <== f4'%(algo,label,nm))
        v=zlib.crc32(buf)&0xffffffff
        if v==f4: print('   crc32 %s <== f4'%label)
        v=zlib.adler32(buf)&0xffffffff
        if v==f4: print('   adler %s <== f4'%label)
