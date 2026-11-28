# -*- coding: utf-8 -*-
import re, os, io

G = r"C:\Users\lukeh\AppData\Local\Temp\opencode\gavn"
ORIG = os.path.join(G, "work2", "orig", "scripts")
PATCH = os.path.join(G, "work2", "patch", "frame_1")
os.makedirs(PATCH, exist_ok=True)

do5 = open(os.path.join(ORIG, "frame_1", "DoAction_5.as"), encoding="utf-8", errors="replace").read()
do1 = open(os.path.join(ORIG, "frame_1", "DoAction.as"), encoding="utf-8", errors="replace").read()

# ---- handler arg counts ----
sig_rx = re.compile(r"function\s+(objEventStsUpd\w+?Hdlr)\s*\(([^)]*)\)")
argc = {}
for m in sig_rx.finditer(do5):
    name, params = m.group(1), m.group(2)
    p = params.strip()
    argc[name] = 0 if p == "" else len([x for x in p.split(",") if x.strip() != ""])
com_params = []
m = re.search(r"function\s+objEventStsUpdComHdlr\s*\(([^)]*)\)", do5)
if m:
    com_params = [x.strip() for x in m.group(1).split(",")]

# ---- ExtendedEvents names ----
ev_names = []
for m in re.finditer(r"ExtendedEvents\.(fav_com_\w+)", do5):
    n = m.group(1)
    if n not in ev_names:
        ev_names.append(n)

# ---- constants ----
const = {}
for m in re.finditer(r'var\s+(DRW_DSPBAS_\w+|STR_FRAME_\w+|N_MODE_\w+)\s*=\s*"([^"]*)"', do1):
    const[m.group(1)] = m.group(2)

# ---- ordered DSPBAS cases from the COM switch ----
i = do5.find("switch(STUP_COM_DSPBAS)")
seg = do5[i:i+40000]
dsp_order = []
for m in re.finditer(r'case\s+(DRW_DSPBAS_\w+)\s*:', seg):
    nm = m.group(1)
    if nm not in dsp_order:
        dsp_order.append(nm)

# ---- handler suffix per DSPBAS short name ----
H = {
 "FM":"Fm","FME":"Fme","FMT":"FmeSet","AM":"Am","CD":"Cd","MP3":"Mp3","IPD":"Ipd",
 "IPV":"Ipv","IPF":"Ipv","USB":"Usb","USV":"Usv","USF":"Usv","VTR":"Vtr","VTF":"Vtr",
 "AUX":"Aux","XM":"Sat","BTA":"Bta","AUOFF":"Off","PICOFF":"","SUD":"Sud","OPNG":"",
 "AGRTOP":"AgrTop","AGRLNA":"AgrLna","AGRLE1":"AgrLe1","AGRLE2":"AgrLe2","AGRSDE":"AgrSde",
 "BKM":"Bkm","AGRVUP":"AgrVup",
 "SETFM":"FmSet","SETFME":"FmeSet","SETAM":"AmSet","SETCD":"CdSet","SETMP3":"Mp3Set",
 "SETIPD":"IpdSet","SETIPV1":"IpvSet1","SETIPV2":"IpvSet2","SETUSB":"UsbSet",
 "SETUSV1":"UsvSet1","SETUSV2":"UsvSet2","SETUSV3":"UsvSet3","SETUSV4":"UsvSet4",
 "SETVTR1":"VtrSet1","SETVTR2":"VtrSet2","SETAUX":"","SETXM":"SatSet","SETBTA":"BtaSet",
 "BL_AU":"",
 "INTOP":"InTop","INSET1":"InSet1","INSET2":"InSet2","INTIM":"InTim","INDX1":"InDx1",
 "INDX2":"InDx2","INDX3":"InDx3","INDX4":"InDx4","INCHK":"InChk","INVER":"InVer",
 "INVRC":"InVrc","INTZN":"InTzn","INDEL":"InDel","INLNA":"InLna","INLE1":"InLe1",
 "INLE2":"InLe2","INLE3":"InLe3","INSEC1":"InSec1","INSEC2":"InSec2","INSEC3":"InSec3",
 "INSEC4":"InSec4","INBLT":"InBlt","INSD":"InSd","INSETD1":"InSetD1","INSETD2":"InSetD2",
 "SEC":"Sec1","MST":"","NOSEC":"","PCT":"Pct",
 "BL_DMN":"HfDmn","BL_DTL":"HfDtl","BL_DIN":"HfDin","BL_TEL":"HfTel","BL_CON":"HfCon",
 "BL_TRN":"","BL_VOL":"HfVol","BL_PAS":"HfPas","BL_MED":"HfMed","BL_HFR":"Hfr",
 "BL_DBS":"Dbs","BL_ODL":"HfOdl","BL_CNF":"HfCnf","BL_PBL":"HfPbl","BL_HSL":"HfHst",
 "BL_RLY":"HfRly","BL_RCV":"HfRcv","BL_MVOL":"HfmVol","BL_MSET":"Hms","BL_MSGRD":"HfMsg",
 "BTCY":"Bta",
}
PRETTY = {
 "FM":"FM","FME":"FM Europe","FMT":"FM Europe Setting","AM":"AM","CD":"CD","MP3":"MP3 / WMA",
 "IPD":"iPod","IPV":"iPod Video","IPF":"iPod Full Display","USB":"USB","USV":"USB Video",
 "USF":"USB Full Display","VTR":"VTR","VTF":"VTR Full Display","AUX":"AUX","XM":"XM / SAT",
 "BTA":"Bluetooth Audio","AUOFF":"Audio Off","PICOFF":"Picture Off","SUD":"Sound Setting",
 "OPNG":"Opening","AGRTOP":"Agree","AGRLNA":"Agree Language","AGRLE1":"Agree Level 1",
 "AGRLE2":"Agree Level 2","AGRSDE":"Agree Side","BKM":"Back Monitor","AGRVUP":"Agree Popup",
 "SETFM":"FM Setting","SETFME":"FM Europe Setting","SETAM":"AM Setting","SETCD":"CD Setting",
 "SETMP3":"MP3 Setting","SETIPD":"iPod Setting","SETIPV1":"iPod Video Setting 1",
 "SETIPV2":"iPod Video Setting 2","SETUSB":"USB Setting","SETUSV1":"USB Video Setting 1",
 "SETUSV2":"USB Video Setting 2","SETUSV3":"USB Video Setting 3","SETUSV4":"USB Video Setting 4",
 "SETVTR1":"VTR Setting 1","SETVTR2":"VTR Setting 2","SETAUX":"AUX Setting","SETXM":"XM Setting",
 "SETBTA":"Bluetooth Audio Setting","BL_AU":"Bluetooth Audio",
 "INTOP":"Information 1","INSET1":"Information Setting 1","INSET2":"Information Setting 2",
 "INTIM":"Information Time","INDX1":"Information Index 1","INDX2":"Information Index 2",
 "INDX3":"Information Index 3","INDX4":"Information Index 4","INCHK":"Information Check",
 "INVER":"Information Version","INVRC":"Information Voice Rec","INTZN":"Information Timezone",
 "INDEL":"Information Delete","INLNA":"Information Language","INLE1":"Information Level 1",
 "INLE2":"Information Level 2","INLE3":"Information Level 3","INSEC1":"Security Setting 1",
 "INSEC2":"Security Setting 2","INSEC3":"Security Setting 3","INSEC4":"Security Setting 4",
 "INBLT":"Bluetooth Info","INSD":"SD Info","INSETD1":"Info Detail 1","INSETD2":"Info Detail 2",
 "SEC":"Security","MST":"Master","NOSEC":"No Security","PCT":"Picture",
 "BL_DMN":"Bluetooth Device Manage","BL_DTL":"Bluetooth Device Detail","BL_DIN":"Bluetooth Dial In",
 "BL_TEL":"Bluetooth Telephone","BL_CON":"Bluetooth Connection","BL_TRN":"Bluetooth Transfer",
 "BL_VOL":"Bluetooth Volume","BL_PAS":"Bluetooth Pass Key","BL_MED":"Bluetooth Mail Edit",
 "BL_HFR":"Bluetooth Handsfree","BL_DBS":"Bluetooth Setting","BL_ODL":"Bluetooth One-touch Dial",
 "BL_CNF":"Bluetooth Confirmation","BL_PBL":"Bluetooth Phone Book","BL_HSL":"Bluetooth History",
 "BL_RLY":"Bluetooth Reply","BL_RCV":"Bluetooth Mail Receive","BL_MVOL":"Bluetooth Mail Volume",
 "BL_MSET":"Bluetooth Mail Setting","BL_MSGRD":"Bluetooth Message Read","BTCY":"Bluetooth Audio Select",
}

screens = []
for nm in dsp_order:
    short = nm[len("DRW_DSPBAS_"):]
    dv = const.get(nm, "")
    suf = H.get(short, "")
    if suf and ("objEventStsUpd" + suf + "Hdlr") not in argc:
        suf = ""
    screens.append((dv, PRETTY.get(short, short), suf))
print("screens:", len(screens), "with handler:", sum(1 for s in screens if s[2]))

# ---- BID -> dspbas nav ----
bidmap = [
    ("00400","4"),("00401","1"),("00403","1"),("00404","5"),("00405","5"),("00406","6"),
    ("00407","5"),("00408","5"),("00409","10"),("00410","7"),("00411","102"),("00412","17"),
    ("00413","15"),("00414","15"),("00415","13"),("00416","50"),("00402","16"),
    ("00511","32"),("00712","30"),("00912","31"),("01109","33"),("01512","38"),("01710","35"),
    ("01913","47"),("01600","10"),
    ("00600","4"),("00800","1"),("01009","2"),("01200","5"),("01800","7"),("02000","17"),
    ("02200","102"),
    ("04100","22"),("04101","23"),("04102","22"),("04128","22"),("04129","22"),("04130","22"),
    ("00100","20"),("02931","80"),("02908","80"),
    ("04300","109"),("04301","109"),("04304","109"),("04305","109"),
]
_bm = {}
for k,v in bidmap:
    _bm[k] = v
bidmap = sorted(_bm.items())

com_defaults = {
    "STUP_COM_DSPBAS": None,
    "STUP_COM_RTCTIM": "**:**",
    "STUP_COM_SKINPTN": "3",
}
def comval(p):
    v = com_defaults.get(p, "0")
    return "0" if v is None else v

out = io.StringIO(); w = out.write
w("// ============ GAVN SIM HOST EMULATOR (clean rebuild v2) ============\n")
w("if (_global.__gavn == undefined) { _global.__gavn = {}; }\n")
w("if (_global.ExtendedEvents == undefined) { _global.ExtendedEvents = {}; }\n")
w("var __g = _global.__gavn;\n")
w("__g.ready=false; __g.cur=-1; __g.pend=null; __g.pendAt=0; __g.hud=null; __g.blankFns={};\n")
w("__g.mkEv = function(n) {\n")
w("  var o={}; o._lst=[];\n")
w("  o.addListener=function(l){var i;for(i=0;i<this._lst.length;i++){if(this._lst[i]==l){return;}}this._lst.push(l);};\n")
w("  o.removeListener=function(l){var i;for(i=this._lst.length-1;i>=0;i--){if(this._lst[i]==l){this._lst.splice(i,1);}}};\n")
w("  o.broadcastMessage=function(){var ev=arguments[0];var a=[];var j;for(j=1;j<arguments.length;j++){a.push(arguments[j]);}var ls=this._lst.concat();for(j=0;j<ls.length;j++){var f=ls[j][ev];if(f!=undefined){f.apply(ls[j],a);}}};\n")
w("  _global.ExtendedEvents[n]=o;\n")
w("};\n")
for n in ev_names:
    w('__g.mkEv("%s");\n' % n)
w("_root.ExtendedEvents=_global.ExtendedEvents;\n")
w("if(_global.MFExt==undefined){_global.MFExt={};}\n")
w("_global.MFExt.doGC=function(){};\n")
w("_global.MFExt.command=function(code){__g.cmd(String(code));};\n")
w("_root.MFExt=_global.MFExt;\n")

w("__g.DSP=[%s];\n" % ",".join('"%s"'%s[0] for s in screens))
w("__g.NAME=[%s];\n" % ",".join('"%s"'%s[1].replace('"',"'") for s in screens))
w("__g.HND=[%s];\n" % ",".join('"%s"'%(("objEventStsUpd"+s[2]+"Hdlr") if s[2] else "") for s in screens))
w("__g.BID={};\n")
for k,v in bidmap:
    w('__g.BID["%s"]="%s";\n' % (k,v))

w("__g.initAud=function(){if(_root.bf_sts_Aud==undefined){return;}var b=_root.bf_sts_Aud;\n")
w("  b.STUP_AUD_STS_SRC1=1;b.STUP_AUD_STS_SRC2=2;b.STUP_AUD_STS_SRC3=5;b.STUP_AUD_STS_SRC4=10;\n")
w("  b.STUP_AUD_STS_SRC5=11;b.STUP_AUD_STS_SRC6=12;b.STUP_AUD_STS_SRC7=14;\n")
w("  b.STUP_AUD_BTN_SRC1=1;b.STUP_AUD_BTN_SRC2=1;b.STUP_AUD_BTN_SRC3=1;b.STUP_AUD_BTN_SRC4=1;\n")
w("  b.STUP_AUD_BTN_SRC5=1;b.STUP_AUD_BTN_SRC6=1;b.STUP_AUD_BTN_SRC7=1;\n")
w("  b.STUP_AUD_STR_BTNSND=\"\";b.chg=\"ON\";};\n")
w("__g.show=function(dspbas){__g.initAud();var a=[dspbas")
for p in com_params[1:]:
    w(',"%s"' % comval(p))
w("];_root.objEventStsUpdComHdlr.apply(null,a);};\n")

for suf in sorted(set(s[2] for s in screens if s[2])):
    fn="objEventStsUpd"+suf+"Hdlr"; n=argc.get(fn,0)
    w('__g.blankFns["%s"]=function(){_root.%s(%s);};\n' % (fn,fn,",".join(['""']*n)))

w("__g.showIdx=function(i){var n=__g.DSP.length;if(i<0||i>=n){return;}__g.cur=i;__g.show(__g.DSP[i]);__g.pend=[__g.HND[i]];__g.pendAt=getTimer()+220;if(__g.hud!=null){__g.hud.text=(i+1)+\"/\"+n+\"  \"+__g.NAME[i];}};\n")
w("__g.cmd=function(code){var d=__g.BID[code];if(d!=undefined){__g.showCur(d);}};\n")
w("__g.showCur=function(dspbas){var i;var n=__g.DSP.length;for(i=0;i<n;i++){if(__g.DSP[i]==dspbas){__g.cur=i;break;}}__g.show(dspbas);if(i<n){__g.pend=[__g.HND[i]];}else{__g.pend=null;}__g.pendAt=getTimer()+220;if(__g.hud!=null&&i<n){__g.hud.text=(i+1)+\"/\"+n+\"  \"+__g.NAME[i];}};\n")
w("__g.tick=function(){if(__g.pend!=null&&getTimer()>=__g.pendAt){var p=__g.pend;__g.pend=null;var i;for(i=0;i<p.length;i++){var f=__g.blankFns[p[i]];if(f!=undefined){f();}}}};\n")

w("__g.mkHud=function(){\n")
w("  if(__g.hud!=null){return;}\n")
w("  var tf=_root.createTextField(\"__gavnHud\",999000,2,1,240,12);\n")
w("  tf.text=\"GAVN SIM\"; tf.textColor=0xFFFFFF; tf.selectable=false; tf._alpha=55;\n")
w("  var fmt=new TextFormat(); fmt.size=9; fmt.font=\"Tahoma\";\n")
w("  tf.setTextFormat(fmt); tf.setNewTextFormat(fmt);\n")
w("  __g.hud=tf;\n")
w("  if(_root.gvHud!=\"1\"){ tf._visible=false; }\n")
w("  var kl=new Object();\n")
w("  kl.onKeyDown=function(){var k=Key.getCode();var n=__g.DSP.length;\n")
w("    if(k==34||k==114){__g.showIdx((__g.cur+1)%n);}\n")
w("    else if(k==33||k==115){__g.showIdx((__g.cur-1+n)%n);}\n")
w("    else if(k==113){__g.hud._visible=!__g.hud._visible;}\n")
w("  };\n")
w("  Key.addListener(kl);\n")
w("};\n")

w("__g.mkZones=function(){\n")
w("  if(_root.__gZone0!=undefined){return;}\n")
w("  var src=[[\"4\",\"btn_am_mc\"],[\"1\",\"btn_fm_mc\"],[\"5\",\"btnDisc_mc\"],[\"10\",\"btnUSB_mc\"],[\"7\",\"btnIPod_mc\"],[\"17\",\"btn_BT_mc\"],[\"15\",\"btnAUX_mc\"]];\n")
w("  var ys=[4,43,82,121,160,199,234];\n")
w("  var i;\n")
w("  for(i=0;i<src.length;i++){\n")
w("    var z=_root.createEmptyMovieClip(\"__gZone\"+i,998000+i);\n")
w("    z.beginFill(0x000000,1);z.moveTo(0,0);z.lineTo(42,0);z.lineTo(42,39);z.lineTo(0,39);z.lineTo(0,0);z.endFill();\n")
w("    z._x=0;z._y=ys[i];z.dsp=src[i][0];\n")
w("    z.onPress=function(){__g.showCur(this.dsp);};\n")
w("    z.onRelease=function(){};\n")
w("  }\n")
w("};\n")

w("__g.boot=function(){\n")
w("  if(__g.ready){return;}\n")
w("  if(_root.objEventStsUpdComHdlr==undefined){return;}\n")
w("  if(_root.Av_Mult_Mc==undefined){return;}\n")
w("  __g.ready=true; if(__g.bootId!=undefined){clearInterval(__g.bootId);}\n")
w("  __g.mkHud();\n")
w("  __g.mkZones();\n")
w("  var d=_root.gvDsp;\n")
w("  if(d!=undefined){ __g.showCur(String(d)); } else { __g.showIdx(3); }\n")
w("  if(_root.gvCmd!=undefined){ __g.cmd(String(_root.gvCmd)); }\n")
w("};\n")
w("__g.bootId=setInterval(__g.boot,120);\n")
w("setInterval(__g.tick,60);\n")
w("// ====================== END HOST EMULATOR ==========================\n\n")

bootstrap = out.getvalue()
open(os.path.join(G, "work2", "host.as"), "w", encoding="utf-8", newline="\n").write(bootstrap)
with open(os.path.join(PATCH, "DoAction.as"), "w", encoding="utf-8", newline="\n") as f:
    f.write(bootstrap); f.write(do1)

print("events:", len(ev_names), "bootstrap bytes:", len(bootstrap), "COM args:", len(com_params))
