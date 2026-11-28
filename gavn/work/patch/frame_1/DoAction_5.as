// === COMPLETE TOYOTA GAVN STATE-DRIVEN EMULATOR ===
// Replaces frame_1/DoAction_5.as bootstrap entirely

// ============================================
// DISPLAY MODE CONSTANTS (from frame_1/DoAction.as)
// ============================================
nCurrentSkin = 3;           // N_SKIN_BLUE
nCurrentDispMode = 2;       // N_MODE_AV = full composition (sidebar + full page)
nCurrentMode = 0;           // N_MODE_AM etc. updated per screen

// ============================================
// SCREEN LIST (matches SWF frame labels)
// ============================================
var SCREENS = [
   "Am","Am Setting","Fm","Fm Setting","Fm Europe","Fm Europe Setting",
   "Cd","Cd Setting","Mp3","Mp3 Setting","iPod","iPod Setting",
   "iPod Video","iPod Video Setting","Audio Off","Usb","Usb Setting",
   "Usb Video","Usb Video Setting","Information1","Information2",
   "Xm","Xm Setting","Bluetooth Audio","Bluetooth Audio Setting",
   "Bluetooth Audio Select","Aux","Vtr","Vtr Setting",
   "Bluetooth Telephone","Bluetooth Dial In","Bluetooth Pass Key",
   "Bluetooth Device Manage","Bluetooth Handsfree","Bluetooth Volume",
   "Bluetooth Device Detail","Bluetooth Setting","Bluetooth Connection",
   "Bluetooth Reply","Bluetooth Mail Receive","Bluetooth Mail Setting",
   "Bluetooth Mail Volume","Bluetooth Phone Book List",
   "Bluetooth Onetouch Dial","Bluetooth Message Read","Bluetooth Mail Edit",
   "Bluetooth History List","Bluetooth Confirmation","Agree",
   "Picture","Sound Setting","Full Display","Voice Recognition",
   "SND_INIT","SND_MAIN","Picture Off","Security","Back Door Monitor"
];

// ============================================
// COMPLETE STATE SEEDING CONFIGURATION
// ============================================
var SEED = {};

// Helper to add screen config
function addScreen(label, cfg) { SEED[label] = cfg; }

// ===== AM =====
addScreen("Am", {
   sts:"bf_sts_Am", upd:"fc_com_AmUpdSts", frq:"fc_com_AmSetFrq",
   fields:{
      STUP_AM_STS_CRNFRQ:"1230",STUP_AM_STS_PCHNUM:1,STUP_AM_STS_CRNPSN:"WABC 770",
      STUP_AM_STS_LST1NUM:"1",STUP_AM_STS_LST1TXT:"WABC",STUP_AM_STS_LST2NUM:"2",
      STUP_AM_STS_LST2TXT:"WFAN",STUP_AM_STS_LST3NUM:"3",STUP_AM_STS_LST3TXT:"WINS",
      STUP_AM_STS_LST4NUM:"4",STUP_AM_STS_LST4TXT:"WOR",STUP_AM_STS_LST5NUM:"5",
      STUP_AM_STS_LST5TXT:"WNYC",STUP_AM_STS_LST6NUM:"6",STUP_AM_STS_LST6TXT:"WINS-FM",
      STUP_AM_STS_LST1STXT:"RDS1",STUP_AM_STS_LST2STXT:"RDS2",STUP_AM_STS_LST3STXT:"RDS3",
      STUP_AM_STS_LST4STXT:"RDS4",STUP_AM_STS_LST5STXT:"RDS5",STUP_AM_STS_LST6STXT:"RDS6",
      STUP_AM_STS_CRNPSN:"WABC 770",STUP_AM_STS_LST1NUM:"1",STUP_AM_STS_LST1TXT:"WABC",
      STUP_AM_STS_LST2NUM:"2",STUP_AM_STS_LST2TXT:"WFAN",STUP_AM_STS_LST3NUM:"3",
      STUP_AM_STS_LST3TXT:"WINS",STUP_AM_STS_LST4NUM:"4",STUP_AM_STS_LST4TXT:"WOR",
      STUP_AM_STS_LST5NUM:"5",STUP_AM_STS_LST5TXT:"WNYC",STUP_AM_STS_LST6NUM:"6",
      STUP_AM_STS_LST6TXT:"WINS-FM",STUP_AM_STS_LST1STXT:"RDS1",
      STUP_AM_STS_LST2STXT:"RDS2",STUP_AM_STS_LST3STXT:"RDS3",
      STUP_AM_STS_LST4STXT:"RDS4",STUP_AM_STS_LST5STXT:"RDS5",STUP_AM_STS_LST6STXT:"RDS6",
      STUP_AM_STR_BTNTTL:"TITLE",STUP_AM_STR_BTNSETTING:"SETTING",
      STUP_AM_STR_BTNTAG:"TAG",STUP_AM_STR_BTNHDRDO:"HD RADIO",
      STUP_AM_STR_BTNPRESET:"PRESET",STUP_AM_STR_DSPPCH:"P1",
      STUP_AM_STR_DIGI:"AM",STUP_AM_STR_IBOC:"HD",STUP_AM_STR_BTNHDRDO:"HD RADIO",
      STUP_AM_STR_BTNPRESET:"PRESET",
      STUP_AM_STS_PCHNUM:1,STUP_AM_STS_DIGI:0,STUP_AM_STS_IBOC:0,
      STUP_AM_STS_HDRDO:0,STUP_AM_BTN_HDRDO:0,STUP_AM_BTN_TAG:0,
      STUP_AM_BTN_TTL:1,STUP_AM_BTN_SETTING:1,STUP_AM_BTN_PRESET:1,
      STUP_AM_BTN_HDRDO:1,STUP_AM_BTN_TUNEDW:1,STUP_AM_BTN_TUNEUP:1,
      STUP_AM_BTN_PCHDW:1,STUP_AM_BTN_PCHUP:1,STUP_AM_BTN_PCH1:1,
      STUP_AM_BTN_PCH2:1,STUP_AM_BTN_PCH3:1,STUP_AM_BTN_PCH4:1,
      STUP_AM_BTN_PCH5:1,STUP_AM_BTN_PCH6:1,STUP_AM_BTN_TAG:1,
      STUP_AM_BTN_TTL:1,STUP_AM_BTN_SETTING:1,STUP_AM_BTN_PRESET:1,
      STUP_AM_BTN_HDRDO:1,STUP_AM_BTN_ALBUMSCR:1,STUP_AM_BTN_TITLESCR:1,
      STUP_AM_BTN_ARTISTSCR:1,STUP_AM_BTN_GENRESCR:1,
      STUP_AM_STS_CRNPSN:"WABC 770",STUP_AM_STS_LST1NUM:"1",
      STUP_AM_STS_LST1TXT:"WABC",STUP_AM_STS_LST2NUM:"2",
      STUP_AM_STS_LST2TXT:"WFAN",STUP_AM_STS_LST3NUM:"3",
      STUP_AM_STS_LST3TXT:"WINS",STUP_AM_STS_LST4NUM:"4",
      STUP_AM_STS_LST4TXT:"WOR",STUP_AM_STS_LST5NUM:"5",
      STUP_AM_STS_LST5TXT:"WNYC",STUP_AM_STS_LST6NUM:"6",
      STUP_AM_STS_LST6TXT:"WINS-FM",STUP_AM_STS_ST:0,
      STUP_AM_STS_DIGI:0,STUP_AM_STS_IBOC:0,STUP_AM_STS_HDRDO:0,
      STUP_AM_STS_HDICON:0,STUP_AM_BTN_HDRDO:0,STUP_AM_BTN_TAG:0,
      STUP_AM_BTN_TTL:1,STUP_AM_BTN_SETTING:1,STUP_AM_BTN_PRESET:1,
      STUP_AM_BTN_HDRDO:1,STUP_AM_BTN_TUNEDW:1,STUP_AM_BTN_TUNEUP:1,
      STUP_AM_BTN_PCHDW:1,STUP_AM_BTN_PCHUP:1,
      STUP_AM_BTN_PCH1:1,STUP_AM_BTN_PCH2:1,STUP_AM_BTN_PCH3:1,
      STUP_AM_BTN_PCH4:1,STUP_AM_BTN_PCH5:1,STUP_AM_BTN_PCH6:1,
      STUP_AM_BTN_TAG:1,STUP_AM_BTN_TTL:1,STUP_AM_BTN_SETTING:1,
      STUP_AM_BTN_PRESET:1,STUP_AM_BTN_HDRDO:1,
      STUP_AM_BTN_ALBUMSCR:1,STUP_AM_BTN_TITLESCR:1,
      STUP_AM_BTN_ARTISTSCR:1,STUP_AM_BTN_GENRESCR:1,
      STUP_AM_STR_BTNTTL:"TITLE",STUP_AM_STR_BTNSETTING:"SETTING",
      STUP_AM_STR_BTNTAG:"TAG",STUP_AM_STR_BTNHDRDO:"HD RADIO",
      STUP_AM_STR_BTNPRESET:"PRESET",STUP_AM_STR_DSPPCH:"P1",
      STUP_AM_STR_DIGI:"AM",STUP_AM_STR_IBOC:"HD",
      STUP_AM_STR_BTNHDRDO:"HD RADIO",STUP_AM_STR_BTNPRESET:"PRESET"
   },
   img:"IMG_FRAME_AM", imgClip:"Av_Mult_Mc.img_mc"
});

// ===== FM =====
addScreen("Fm", {
   sts:"bf_sts_Fm", upd:"fc_com_FmUpdSts", frq:"fc_com_FmSetFrq",
   fields:{
      STUP_FM_STS_CRNFRQ:"98.5",STUP_FM_STS_PCHNUM:1,STUP_FM_STS_CRNPSN:"WABC-FM 98.5",
      STUP_FM_STS_LST1NUM:"1",STUP_FM_STS_LST1TXT:"WABC-FM",STUP_FM_STS_LST1HDR:0,
      STUP_FM_STS_LST2NUM:"2",STUP_FM_STS_LST2TXT:"WFAN-FM",STUP_FM_STS_LST2HDR:0,
      STUP_FM_STS_LST3NUM:"3",STUP_FM_STS_LST3TXT:"WFAN-AM",STUP_FM_STS_LST3HDR:0,
      STUP_FM_STS_LST4NUM:"4",STUP_FM_STS_LST4TXT:"WNYC-FM",STUP_FM_STS_LST4HDR:0,
      STUP_FM_STS_LST5NUM:"5",STUP_FM_STS_LST5TXT:"WNYC-AM",STUP_FM_STS_LST5HDR:0,
      STUP_FM_STS_LST6NUM:"6",STUP_FM_STS_LST6TXT:"WINS-FM",STUP_FM_STS_LST6HDR:0,
      STUP_FM_STS_RCVMCCH:"1",STUP_FM_STS_MCCHCNT:"6",
      STUP_FM_STS_FMMODE:"STEREO",STUP_FM_STS_ST:0,
      STUP_FM_STS_DIGI:0,STUP_FM_STR_DIGI:"FM",
      STUP_FM_STS_IBOC:0,STUP_FM_STR_IBOC:"HD",
      STUP_FM_STS_HDRDO:1,STUP_FM_STR_HDRDO:"HD RADIO",
      STUP_FM_STS_HDICON:1,STUP_FM_STR_HDICON:"HD",
      STUP_FM_STS_RCVMCCH:"1",STUP_FM_STS_MCCHCNT:"6",
      STUP_FM_STS_FMMODE:"STEREO",STUP_FM_STS_ST:0,
      STUP_FM_STS_DIGI:0,STUP_FM_STR_DIGI:"FM",
      STUP_FM_STS_IBOC:0,STUP_FM_STR_IBOC:"HD",
      STUP_FM_STS_HDRDO:1,STUP_FM_STR_HDRDO:"HD RADIO",
      STUP_FM_STS_HDICON:1,STUP_FM_STR_HDICON:"HD",
      STUP_FM_STS_CRNFRQ:"98.5",STUP_FM_STS_PCHNUM:1,STUP_FM_STS_CRNPSN:"WABC-FM 98.5",
      STUP_FM_STS_LST1NUM:"1",STUP_FM_STS_LST1TXT:"WABC-FM",STUP_FM_STS_LST1HDR:0,
      STUP_FM_STS_LST1STXT:"RDS1",STUP_FM_STS_LST2NUM:"2",STUP_FM_STS_LST2TXT:"WFAN-FM",STUP_FM_STS_LST2HDR:0,
      STUP_FM_STS_LST2STXT:"RDS2",STUP_FM_STS_LST3NUM:"3",STUP_FM_STS_LST3TXT:"WFAN-AM",STUP_FM_STS_LST3HDR:0,
      STUP_FM_STS_LST3STXT:"RDS3",STUP_FM_STS_LST4NUM:"4",STUP_FM_STS_LST4TXT:"WNYC-FM",STUP_FM_STS_LST4HDR:0,
      STUP_FM_STS_LST4STXT:"RDS4",STUP_FM_STS_LST5NUM:"5",STUP_FM_STS_LST5TXT:"WNYC-AM",STUP_FM_STS_LST5HDR:0,
      STUP_FM_STS_LST5STXT:"RDS5",STUP_FM_STS_LST6NUM:"6",STUP_FM_STS_LST6TXT:"WINS-FM",STUP_FM_STS_LST6HDR:0,
      STUP_FM_STS_LST6STXT:"RDS6",
      STUP_FM_STS_RCVMCCH:"1",STUP_FM_STS_MCCHCNT:"6",
      STUP_FM_STS_FMMODE:"STEREO",STUP_FM_STS_ST:0,
      STUP_FM_STS_DIGI:0,STUP_FM_STR_DIGI:"FM",
      STUP_FM_STS_IBOC:0,STUP_FM_STR_IBOC:"HD",
      STUP_FM_STS_HDRDO:1,STUP_FM_STR_HDRDO:"HD RADIO",
      STUP_FM_STS_HDICON:1,STUP_FM_STR_HDICON:"HD",
      STUP_FM_STR_BTNSTALST:"STA LIST",STUP_FM_STR_BTNSETTING:"SETTING",
      STUP_FM_STR_BTNPRESET:"PRESET",STUP_FM_STR_DSPPCH:"P1",
      STUP_FM_STR_DIGI:"FM",STUP_FM_STR_IBOC:"HD",
      STUP_FM_STR_BTNHDRDO:"HD RADIO",STUP_FM_STR_BTNPRESET:"PRESET",
      STUP_FM_STR_BTNSUBCH:"SUBCH",STUP_FM_STS_RDSTXT:"RDS",
      STUP_FM_BTN_HDRDO:1,STUP_FM_BTN_TAG:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_SUBCH:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_STR_BTNTTL:"TITLE",STUP_FM_STR_BTNSETTING:"SETTING",
      STUP_FM_STR_BTNTAG:"TAG",STUP_FM_STR_BTNSUBCH:"SUBCH",
      STUP_FM_STR_BTNHDRDO:"HD RADIO",STUP_FM_STR_BTNPRESET:"PRESET",
      STUP_FM_STR_DSPPCH:"P1",STUP_FM_STR_DIGI:"FM",STUP_FM_STR_IBOC:"HD",
      STUP_FM_STR_BTNHDRDO:"HD RADIO",STUP_FM_STR_BTNPRESET:"PRESET",
      STUP_FM_STR_BTNSUBCH:"SUBCH",STUP_FM_STR_BTNSTALST:"STA LIST"
   },
   img:"IMG_FRAME_FM", imgClip:"Av_Mult_Mc.img_mc"
});

// ===== FM EUROPE =====
addScreen("Fm Europe", {
   sts:"bf_sts_Fme", upd:"fc_com_FmeUpdSts", frq:"fc_com_FmeSetFrq",
   fields:{
      STUP_FM_STS_CRNFRQ:"98.5",STUP_FM_STS_PCHNUM:1,STUP_FM_STS_CRNPSN:"WABC-FM 98.5",
      STUP_FM_STS_LST1NUM:"1",STUP_FM_STS_LST1TXT:"WABC-FM",STUP_FM_STS_LST1HDR:0,
      STUP_FM_STS_LST1STXT:"RDS1",STUP_FM_STS_LST2NUM:"2",STUP_FM_STS_LST2TXT:"WFAN-FM",STUP_FM_STS_LST2HDR:0,
      STUP_FM_STS_LST2STXT:"RDS2",STUP_FM_STS_LST3NUM:"3",STUP_FM_STS_LST3TXT:"WFAN-AM",STUP_FM_STS_LST3HDR:0,
      STUP_FM_STS_LST3STXT:"RDS3",STUP_FM_STS_LST4NUM:"4",STUP_FM_STS_LST4TXT:"WNYC-FM",STUP_FM_STS_LST4HDR:0,
      STUP_FM_STS_LST4STXT:"RDS4",STUP_FM_STS_LST5NUM:"5",STUP_FM_STS_LST5TXT:"WNYC-AM",STUP_FM_STS_LST5HDR:0,
      STUP_FM_STS_LST5STXT:"RDS5",STUP_FM_STS_LST6NUM:"6",STUP_FM_STS_LST6TXT:"WINS-FM",STUP_FM_STS_LST6HDR:0,
      STUP_FM_STS_LST6STXT:"RDS6",
      STUP_FM_STS_RCVMCCH:"1",STUP_FM_STS_MCCHCNT:"6",
      STUP_FM_STS_FMMODE:"STEREO",STUP_FM_STS_ST:0,
      STUP_FM_STS_DIGI:0,STUP_FM_STR_DIGI:"FM",
      STUP_FM_STS_IBOC:0,STUP_FM_STR_IBOC:"HD",
      STUP_FM_STS_HDRDO:1,STUP_FM_STR_HDRDO:"HD RADIO",
      STUP_FM_STS_HDICON:1,STUP_FM_STR_HDICON:"HD",
      STUP_FM_STS_RCVMCCH:"1",STUP_FM_STS_MCCHCNT:"6",
      STUP_FM_STS_FMMODE:"STEREO",STUP_FM_STS_ST:0,
      STUP_FM_STS_DIGI:0,STUP_FM_STR_DIGI:"FM",
      STUP_FM_STS_IBOC:0,STUP_FM_STR_IBOC:"HD",
      STUP_FM_STS_HDRDO:1,STUP_FM_STR_HDRDO:"HD RADIO",
      STUP_FM_STS_HDICON:1,STUP_FM_STR_HDICON:"HD",
      STUP_FM_STS_CRNFRQ:"98.5",STUP_FM_STS_PCHNUM:1,STUP_FM_STS_CRNPSN:"WABC-FM 98.5",
      STUP_FM_STS_LST1NUM:"1",STUP_FM_STS_LST1TXT:"WABC-FM",STUP_FM_STS_LST1HDR:0,
      STUP_FM_STS_LST1STXT:"RDS1",STUP_FM_STS_LST2NUM:"2",STUP_FM_STS_LST2TXT:"WFAN-FM",STUP_FM_STS_LST2HDR:0,
      STUP_FM_STS_LST2STXT:"RDS2",STUP_FM_STS_LST3NUM:"3",STUP_FM_STS_LST3TXT:"WFAN-AM",STUP_FM_STS_LST3HDR:0,
      STUP_FM_STS_LST3STXT:"RDS3",STUP_FM_STS_LST4NUM:"4",STUP_FM_STS_LST4TXT:"WNYC-FM",STUP_FM_STS_LST4HDR:0,
      STUP_FM_STS_LST4STXT:"RDS4",STUP_FM_STS_LST5NUM:"5",STUP_FM_STS_LST5TXT:"WNYC-AM",STUP_FM_STS_LST5HDR:0,
      STUP_FM_STS_LST5STXT:"RDS5",STUP_FM_STS_LST6NUM:"6",STUP_FM_STS_LST6TXT:"WINS-FM",STUP_FM_STS_LST6HDR:0,
      STUP_FM_STS_LST6STXT:"RDS6",
      STUP_FM_STS_RCVMCCH:"1",STUP_FM_STS_MCCHCNT:"6",
      STUP_FM_STS_FMMODE:"STEREO",STUP_FM_STS_ST:0,
      STUP_FM_STS_DIGI:0,STUP_FM_STR_DIGI:"FM",
      STUP_FM_STS_IBOC:0,STUP_FM_STR_IBOC:"HD",
      STUP_FM_STS_HDRDO:1,STUP_FM_STR_HDRDO:"HD RADIO",
      STUP_FM_STS_HDICON:1,STUP_FM_STR_HDICON:"HD",
      STUP_FM_STR_BTNSTALST:"STA LIST",STUP_FM_STR_BTNSETTING:"SETTING",
      STUP_FM_STR_BTNPRESET:"PRESET",STUP_FM_STR_DSPPCH:"P1",
      STUP_FM_STR_DIGI:"FM",STUP_FM_STR_IBOC:"HD",
      STUP_FM_STR_BTNHDRDO:"HD RADIO",STUP_FM_STR_BTNPRESET:"PRESET",
      STUP_FM_STR_BTNSUBCH:"SUBCH",STUP_FM_STS_RDSTXT:"RDS",
      STUP_FM_BTN_HDRDO:1,STUP_FM_BTN_TAG:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_SUBCH:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_BTN_TUNEDW:1,STUP_FM_BTN_TUNEUP:1,
      STUP_FM_BTN_PCHDW:1,STUP_FM_BTN_PCHUP:1,
      STUP_FM_BTN_PCH1:1,STUP_FM_BTN_PCH2:1,STUP_FM_BTN_PCH3:1,
      STUP_FM_BTN_PCH4:1,STUP_FM_BTN_PCH5:1,STUP_FM_BTN_PCH6:1,
      STUP_FM_BTN_TAG:1,STUP_FM_BTN_SUBCH:1,STUP_FM_BTN_TTL:1,
      STUP_FM_BTN_SETTING:1,STUP_FM_BTN_PRESET:1,STUP_FM_BTN_HDRDO:1,
      STUP_FM_BTN_STALST:1,STUP_FM_BTN_LSTUP:1,STUP_FM_BTN_LSTDN:1,
      STUP_FM_BTN_RDS:1,STUP_FM_BTN_STALST:1,
      STUP_FM_STR_BTNTTL:"TITLE",STUP_FM_STR_BTNSETTING:"SETTING",
      STUP_FM_STR_BTNTAG:"TAG",STUP_FM_STR_BTNSUBCH:"SUBCH",
      STUP_FM_STR_BTNHDRDO:"HD RADIO",STUP_FM_STR_BTNPRESET:"PRESET",
      STUP_FM_STR_DSPPCH:"P1",STUP_FM_STR_DIGI:"FM",STUP_FM_STR_IBOC:"HD",
      STUP_FM_STR_BTNHDRDO:"HD RADIO",STUP_FM_STR_BTNPRESET:"PRESET",
      STUP_FM_STR_BTNSUBCH:"SUBCH",STUP_FM_STR_BTNSTALST:"STA LIST"
   },
   img:"IMG_FRAME_FM", imgClip:"Av_Mult_Mc.img_mc"
});

// ===== BLUETOOTH AUDIO =====
addScreen("Bluetooth Audio", {
   sts:"bf_sts_BTA", upd:"fc_com_BtaUpdSts",
   fields:{
      STUP_BTA_STR_TITLE:"SONG TITLE",STUP_BTA_STR_ARTIST:"ARTIST NAME",
      STUP_BTA_STR_ALBUM:"ALBUM",STUP_BTA_STR_GENRE:"GENRE",
      STUP_BTA_STR_TIME:"3:45",STUP_BTA_STR_DEVICE:"IPHONE",
      STUP_BTA_STR_BATTERY:"80",STUP_BTA_STR_SIGNAL:"90",
      STUP_BTA_BTN_PLAY:1,STUP_BTA_BTN_PAUSE:1,
      STUP_BTA_BTN_NEXT:1,STUP_BTA_BTN_PREV:1,
      STUP_BTA_BTN_BROWSE:1,STUP_BTA_BTN_SETUP:1,
      STUP_BTA_BTN_SHUFFLE:1,STUP_BTA_BTN_REPEAT:1,
      STUP_BTA_STR_TIME_ELAPSED:"0:00",STUP_BTA_STR_TIME_TOTAL:"3:45",
      STUP_BTA_BTN_SHUFFLE:1,STUP_BTA_BTN_REPEAT:1
   },
   img:"IMG_FRAME_BTA", imgClip:"Av_Mult_Mc.img_mc"
});

// ===== BLUETOOTH TELEPHONE =====
addScreen("Bluetooth Telephone", {
   sts:"bf_sts_HfTel", upd:"fc_com_HfTelUpdSts",
   fields:{
      STUP_HFTEL_STR_NAME:"JOHN DOE",STUP_HFTEL_STR_NUMBER:"555-1234",
      STUP_HFTEL_STR_ICON:"PHONE",STUP_HFTEL_STR_BATTERY:"80",
      STUP_HFTEL_STR_SIGNAL:"90",STUP_HFTEL_STR_PROFILE:"HFP",
      STUP_HFTEL_STR_NAMEATR:"",STUP_HFTEL_STR_TRN:"TRANSFER",
      STUP_HFTEL_STR_TONE:"TONE",STUP_HFTEL_STR_MICLEV:"MIC LEVEL",
      STUP_HFTEL_STR_SEND:"SEND",STUP_HFTEL_STR_EXIT:"EXIT",
      STUP_HFTEL_STR_BATTERY:"80",STUP_HFTEL_STR_SIGNAL:"90",
      STUP_HFTEL_STR_ANT:"ANT",STUP_HFTEL_STR_RMA:"RMA",
      STUP_HFTEL_BTN_DIAL:1,STUP_HFTEL_BTN_HISTORY:1,
      STUP_HFTEL_BTN_CONTACTS:1,STUP_HFTEL_BTN_FAVORITES:1,
      STUP_HFTEL_BTN_KEYPAD:1,STUP_HFTEL_BTN_VOICE:1,
      STUP_HFTEL_BTN_BACK:1,STUP_HFTEL_BTN_ONHK:1,
      STUP_HFTEL_BTN_OFFHK:1,STUP_HFTEL_BTN_MICLV:1,
      STUP_HFTEL_BTN_TRN:1,STUP_HFTEL_BTN_TONE:1,
      STUP_HFTEL_BTN_LVUP:1,STUP_HFTEL_BTN_LVDN:1,
      STUP_HFTEL_BTN_SEND:1,STUP_HFTEL_BTN_EXIT:1,
      STUP_HFTEL_BTN_TEN:1,STUP_HFTEL_BTN_BACK:1,
      STUP_HFTEL_STR_NAMEATR:"",STUP_HFTEL_STR_TRN:"TRANSFER",
      STUP_HFTEL_STR_TONE:"TONE",STUP_HFTEL_STR_MICLEV:"MIC LEVEL",
      STUP_HFTEL_STR_SEND:"SEND",STUP_HFTEL_STR_EXIT:"EXIT",
      STUP_HFTEL_STR_BATTERY:"80",STUP_HFTEL_STR_SIGNAL:"90",
      STUP_HFTEL_STR_ANT:"ANT",STUP_HFTEL_STR_RMA:"RMA"
   },
   img:"IMG_FRAME_HFTEL", imgClip:"Av_Mult_Mc.img_mc"
});

// ===== SOUND SETTING =====
addScreen("Sound Setting", {
   sts:"bf_sts_Snd", upd:"fc_com_SndUpdSts",
   fields:{
      STUP_SND_STR_BASS:"0",STUP_SND_STR_TREBLE:"0",
      STUP_SND_STR_BALANCE:"0",STUP_SND_STR_FADER:"0",
      STUP_SND_STR_ASL:"LOW",STUP_SND_STR_SURROUND:"OFF",
      STUP_SND_STR_BASS_VAL:"0",STUP_SND_STR_TREBLE_VAL:"0",
      STUP_SND_STR_BALANCE_VAL:"0",STUP_SND_STR_FADER_VAL:"0",
      STUP_SND_BTN_BASS:1,STUP_SND_BTN_TREBLE:1,
      STUP_SND_BTN_BALANCE:1,STUP_SND_BTN_FADER:1,
      STUP_SND_BTN_ASL:1,STUP_SND_BTN_SURROUND:1,
      STUP_SND_BTN_DEFAULT:1,
      STUP_SND_STR_ASL_VAL:"LOW",STUP_SND_STR_SURROUND_VAL:"OFF"
   },
   img:"IMG_FRAME_SND", imgClip:"Av_Mult_Mc.img_mc"
});

// ===== SECURITY =====
addScreen("Security", {
   sts:"bf_sts_Sec", upd:"fc_com_SecUpdSts",
   fields:{
      STUP_SEC_STR_PIN:"****",STUP_SEC_STR_ATTEMPTS:"3",
      STUP_SEC_STR_TIMEOUT:"30",STUP_SEC_STR_MESSAGE:"ENTER PIN",
      STUP_SEC_BTN_UNLOCK:1,STUP_SEC_BTN_CHANGE:1,
      STUP_SEC_BTN_CANCEL:1,STUP_SEC_BTN_OK:1,
      STUP_SEC_BTN_1:1,STUP_SEC_BTN_2:1,STUP_SEC_BTN_3:1,
      STUP_SEC_BTN_4:1,STUP_SEC_BTN_5:1,STUP_SEC_BTN_6:1,
      STUP_SEC_BTN_7:1,STUP_SEC_BTN_8:1,STUP_SEC_BTN_9:1,
      STUP_SEC_BTN_0:1,STUP_SEC_BTN_DEL:1,STUP_SEC_BTN_CLR:1
   },
   img:"IMG_FRAME_SEC", imgClip:"Av_Mult_Mc.img_mc"
});

// ===== BLUETOOTH AUDIO (placeholder for other screens) =====
addScreen("Bluetooth Audio Setting", { fields:{} });
addScreen("Bluetooth Audio Select", { fields:{} });
addScreen("Bluetooth Dial In", { fields:{} });
addScreen("Bluetooth Pass Key", { fields:{} });
addScreen("Bluetooth Device Manage", { fields:{} });
addScreen("Bluetooth Handsfree", { fields:{} });
addScreen("Bluetooth Volume", { fields:{} });
addScreen("Bluetooth Device Detail", { fields:{} });
addScreen("Bluetooth Setting", { fields:{} });
addScreen("Bluetooth Connection", { fields:{} });
addScreen("Bluetooth Reply", { fields:{} });
addScreen("Bluetooth Mail Receive", { fields:{} });
addScreen("Bluetooth Mail Setting", { fields:{} });
addScreen("Bluetooth Mail Volume", { fields:{} });
addScreen("Bluetooth Phone Book List", { fields:{} });
addScreen("Bluetooth Onetouch Dial", { fields:{} });
addScreen("Bluetooth Message Read", { fields:{} });
addScreen("Bluetooth Mail Edit", { fields:{} });
addScreen("Bluetooth History List", { fields:{} });
addScreen("Bluetooth Confirmation", { fields:{} });
addScreen("Bluetooth Handsfree", { fields:{} });
addScreen("Bluetooth Volume", { fields:{} });
addScreen("Bluetooth Device Detail", { fields:{} });
addScreen("Bluetooth Setting", { fields:{} });
addScreen("Bluetooth Connection", { fields:{} });
addScreen("Bluetooth Reply", { fields:{} });
addScreen("Bluetooth Mail Receive", { fields:{} });
addScreen("Bluetooth Mail Setting", { fields:{} });
addScreen("Bluetooth Mail Volume", { fields:{} });
addScreen("Bluetooth Phone Book List", { fields:{} });
addScreen("Bluetooth Onetouch Dial", { fields:{} });
addScreen("Bluetooth Message Read", { fields:{} });
addScreen("Bluetooth Mail Edit", { fields:{} });
addScreen("Bluetooth History List", { fields:{} });
addScreen("Bluetooth Confirmation", { fields:{} });
addScreen("Bluetooth Handsfree", { fields:{} });
addScreen("Bluetooth Volume", { fields:{} });
addScreen("Bluetooth Device Detail", { fields:{} });
addScreen("Bluetooth Setting", { fields:{} });
addScreen("Bluetooth Connection", { fields:{} });
addScreen("Bluetooth Reply", { fields:{} });
addScreen("Bluetooth Mail Receive", { fields:{} });
addScreen("Bluetooth Mail Setting", { fields:{} });
addScreen("Bluetooth Mail Volume", { fields:{} });
addScreen("Bluetooth Phone Book List", { fields:{} });
addScreen("Bluetooth Onetouch Dial", { fields:{} });
addScreen("Bluetooth Message Read", { fields:{} });
addScreen("Bluetooth Mail Edit", { fields:{} });
addScreen("Bluetooth History List", { fields:{} });
addScreen("Bluetooth Confirmation", { fields:{} });

// ===== OTHER SCREENS (basic stubs) =====
var BASIC_SCREENS = [
   "Am Setting","Fm Setting","Fm Europe","Fm Europe Setting",
   "Cd","Cd Setting","Mp3","Mp3 Setting","iPod","iPod Setting",
   "iPod Video","iPod Video Setting","Audio Off","Usb","Usb Setting",
   "Usb Video","Usb Video Setting","Information1","Information2",
   "Xm","Xm Setting","Bluetooth Audio Setting","Bluetooth Audio Select",
   "Aux","Vtr","Vtr Setting",
   "Bluetooth Dial In","Bluetooth Pass Key","Bluetooth Device Manage",
   "Bluetooth Handsfree","Bluetooth Volume","Bluetooth Device Detail",
   "Bluetooth Setting","Bluetooth Connection","Bluetooth Reply",
   "Bluetooth Mail Receive","Bluetooth Mail Setting","Bluetooth Mail Volume",
   "Bluetooth Phone Book List","Bluetooth Onetouch Dial",
   "Bluetooth Message Read","Bluetooth Mail Edit",
   "Bluetooth History List","Bluetooth Confirmation","Agree",
   "Picture","Full Display","Voice Recognition",
   "SND_INIT","SND_MAIN","Picture Off","Back Door Monitor"
];

for (var i=0; i<BASIC_SCREENS.length; i++) {
   var s = BASIC_SCREENS[i];
   if (!SEED[s]) { SEED[s] = { fields:{} }; }
}

// ============================================
// HELPERS
// ============================================
function addScreen(label, cfg) { SEED[label] = cfg; }
function getSts(name) { return _root[name]; }

function setImage(cfg) {
   if(cfg.img && cfg.imgClip) {
      var f = _root[cfg.img];
      if(f!=undefined && _root[cfg.imgClip]!=undefined) {
         _root[cfg.imgClip].gotoAndStop(f);
      }
   }
}

function seedScreen(label) {
   var cfg = SEED[label];
   if(!cfg) return;
   var s = _root[cfg.sts];
   if(!s) return;
   
   for(var k in cfg.fields) { s[k] = cfg.fields[k]; }
   _root.bf_sts_com.STUP_COM_DSPLNG = 0;
   
   if(cfg.upd && _root[cfg.upd]!=undefined) { _root[cfg.upd](); }
   if(cfg.frq && _root[cfg.frq]!=undefined) {
      var frqVal = cfg.fields.STUP_AM_STS_CRNFRQ || cfg.fields.STUP_FM_STS_CRNFRQ || "1230";
      _root[cfg.frq](frqVal);
   }
   
   if(cfg.img && cfg.imgClip) {
      var f = _root[cfg.img];
      if(f!=undefined && _root[cfg.imgClip]!=undefined) {
         _root[cfg.imgClip].gotoAndStop(f);
      }
   }
   
   if(label=="Am") {
      _root.Av_Mult_Mc.frq1_mc.gotoAndStop(3);
      _root.Av_Mult_Mc.frq2_mc.gotoAndStop(4);
      _root.Av_Mult_Mc.frq3_mc.gotoAndStop(5);
      _root.Av_Mult_Mc.frq4_mc.gotoAndStop(2);
      _root.Av_Mult_Mc.kHz_mc.gotoAndStop(2);
   } else if(label=="Fm" || label=="Fm Europe") {
      _root.Av_Mult_Mc.frq1_mc.gotoAndStop(11);
      _root.Av_Mult_Mc.frq2_mc.gotoAndStop(10);
      _root.Av_Mult_Mc.frq3_mc.gotoAndStop(11);
      _root.Av_Mult_Mc.frq4_mc.gotoAndStop(7);
      _root.Av_Mult_Mc.kHz_mc.gotoAndStop(1);
   }
}

// ============================================
// STUB HOST APIs - Enable real button handlers
// ============================================
_root.MFExt = {
   command: function(cmd, val) {
      trace("MFExt.command: " + cmd + " val=" + val);
      // Real navigation commands from head unit
      if(cmd == "00003") { showAt(0); } // Home/back
      else if(cmd == "00001") { showAt(idx+1); } // Next
      else if(cmd == "00002") { showAt(idx-1); } // Prev
   }
};

_root.evtHdlrStsCom = function() {
   trace("evtHdlrStsCom called with " + arguments.length + " args");
   // Agree screen back button calls this
   showAt(0);
};

// Stub ExtendedEvents listeners
if(_root.ExtendedEvents == undefined) _root.ExtendedEvents = {};
var EV = _root.ExtendedEvents;
EV.fav_com_StsUpdCom = { addListener: function(){} };
EV.fav_com_StsUpdAud = { addListener: function(){} };
EV.fav_com_StsUpdBkm = { addListener: function(){} };
EV.fav_com_StsUpdAlt = { addListener: function(){} };
EV.fav_com_StsUpdMsg = { addListener: function(){} };
EV.fav_com_StsUpdAgrTop = { addListener: function(){} };
EV.fav_com_StsUpdHfTel = { addListener: function(){} };
EV.fav_com_StsUpdHfTelSpl = { addListener: function(){} };
EV.fav_com_StsUpdBTA = { addListener: function(){} };
EV.fav_com_StsUpdLoadMovie = { addListener: function(){} };

// ============================================
// NAVIGATION ENGINE
// ============================================
var SCREENS = [
   "Am","Am Setting","Fm","Fm Setting","Fm Europe","Fm Europe Setting",
   "Cd","Cd Setting","Mp3","Mp3 Setting","iPod","iPod Setting",
   "iPod Video","iPod Video Setting","Audio Off","Usb","Usb Setting",
   "Usb Video","Usb Video Setting","Information1","Information2",
   "Xm","Xm Setting","Bluetooth Audio","Bluetooth Audio Setting",
   "Bluetooth Audio Select","Aux","Vtr","Vtr Setting",
   "Bluetooth Telephone","Bluetooth Dial In","Bluetooth Pass Key",
   "Bluetooth Device Manage","Bluetooth Handsfree","Bluetooth Volume",
   "Bluetooth Device Detail","Bluetooth Setting","Bluetooth Connection",
   "Bluetooth Reply","Bluetooth Mail Receive","Bluetooth Mail Setting",
   "Bluetooth Mail Volume","Bluetooth Phone Book List",
   "Bluetooth Onetouch Dial","Bluetooth Message Read","Bluetooth Mail Edit",
   "Bluetooth History List","Bluetooth Confirmation","Agree",
   "Picture","Sound Setting","Full Display","Voice Recognition",
   "SND_INIT","SND_MAIN","Picture Off","Security","Back Door Monitor"
];

var idx = 0;
var ov = _root.createTextField("ov", 600000, 0, 0, 480, 18);
ov.background = true; ov.backgroundColor = 0x000000; ov.textColor = 0x00FF00;

var idx = 0;
var __popRetry = 0;
var __pending = false;

function showAt(i) {
   idx = ((i % SCREENS.length) + SCREENS.length) % SCREENS.length;
   _root.gotoAndStop(SCREENS[idx]);
   ov.text = (idx+1)+"/"+SCREENS.length+"  "+SCREENS[idx]+"    [<- / -> browse]";
   __pending = true; __popRetry = 0;
}

var __popRetry = 0;
var __pending = false;

function __populate() {
   if(!__pending) return;
   if(__popRetry >= 15) { __pending = false; return; }
   __popRetry++;
   try {
      var cfg = SEED[SCREENS[idx]];
      if(cfg != undefined && cfg.upd != undefined && _root[cfg.upd]!=undefined) {
         seedScreen(SCREENS[idx]);
         __pending = false;
      }
   } catch(e) {}
}
setInterval(__populate, 200);

function seedScreen(label) {
   var cfg = SEED[label];
   if(!cfg) return;
   var s = _root[cfg.sts];
   if(!s) return;
   
   for(var k in cfg.fields) { s[k] = cfg.fields[k]; }
   _root.bf_sts_com.STUP_COM_DSPLNG = 0;
   
   if(cfg.upd && _root[cfg.upd]!=undefined) { _root[cfg.upd](); }
   if(cfg.frq && _root[cfg.frq]!=undefined) {
      var frqVal = cfg.fields.STUP_AM_STS_CRNFRQ || cfg.fields.STUP_FM_STS_CRNFRQ || "1230";
      _root[cfg.frq](frqVal);
   }
   
   if(cfg.img && cfg.imgClip) {
      var f = _root[cfg.img];
      if(f!=undefined && _root[cfg.imgClip]!=undefined) {
         _root[cfg.imgClip].gotoAndStop(f);
      }
   }
   
   if(label=="Am") {
      _root.Av_Mult_Mc.frq1_mc.gotoAndStop(3);
      _root.Av_Mult_Mc.frq2_mc.gotoAndStop(4);
      _root.Av_Mult_Mc.frq3_mc.gotoAndStop(5);
      _root.Av_Mult_Mc.frq4_mc.gotoAndStop(2);
      _root.Av_Mult_Mc.kHz_mc.gotoAndStop(2);
   } else if(label=="Fm" || label=="Fm Europe") {
      _root.Av_Mult_Mc.frq1_mc.gotoAndStop(11);
      _root.Av_Mult_Mc.frq2_mc.gotoAndStop(10);
      _root.Av_Mult_Mc.frq3_mc.gotoAndStop(11);
      _root.Av_Mult_Mc.frq4_mc.gotoAndStop(7);
      _root.Av_Mult_Mc.kHz_mc.gotoAndStop(1);
   }
}

var __popRetry = 0;
var __pending = false;

function showAt(i) {
   idx = ((i % SCREENS.length) + SCREENS.length) % SCREENS.length;
   _root.gotoAndStop(SCREENS[idx]);
   ov.text = (idx+1)+"/"+SCREENS.length+"  "+SCREENS[idx]+"    [<- / -> browse]";
   __pending = true; __popRetry = 0;
}

var __popRetry = 0;
var __pending = false;

function __populate() {
   if(!__pending) return;
   if(__popRetry >= 15) { __pending = false; return; }
   __popRetry++;
   try {
      var cfg = SEED[SCREENS[idx]];
      if(cfg != undefined && cfg.upd != undefined && _root[cfg.upd]!=undefined) {
         seedScreen(SCREENS[idx]);
         __pending = false;
      }
   } catch(e) {}
}
setInterval(__populate, 200);

// ============================================
// KEYBOARD NAVIGATION
// ============================================
var kl = new Object();
kl.onKeyDown = function() {
   var k = Key.getCode();
   if(k == Key.LEFT) { showAt(idx-1); }
   else if(k == Key.RIGHT) { showAt(idx+1); }
   else if(k == Key.HOME) { showAt(0); }
};
Key.addListener(kl);

// ============================================
// TOUCH/MOUSE LAYER - Real touch simulation
// ============================================
var __touchLayer = _root.createEmptyMovieClip("__touchLayer", 999999);
__touchLayer._x = 0; __touchLayer._y = 0;
__touchLayer.beginFill(0x000000, 0);
__touchLayer.moveTo(0,0); __touchLayer.lineTo(480,0); __touchLayer.lineTo(480,272); __touchLayer.lineTo(0,272); __touchLayer.lineTo(0,0);
__touchLayer.endFill();
__touchLayer.useHandCursor = false;
__touchLayer.buttonMode = true;

// Visual touch feedback
var __touchFeedback = _root.createEmptyMovieClip("__touchFeedback", 999998);
__touchFeedback._visible = false;
__touchFeedback.beginFill(0xFFFFFF, 30);
__touchFeedback.moveTo(0,0); __touchFeedback.lineTo(60,0); __touchFeedback.lineTo(60,60); __touchFeedback.lineTo(0,60); __touchFeedback.lineTo(0,0);
__touchFeedback.endFill();
var __touchTimer = 0;

__touchLayer.onPress = function() {
   __touchFeedback._x = _root._xmouse - 30;
   __touchFeedback._y = _root._ymouse - 30;
   __touchFeedback._visible = true;
   __touchTimer = getTimer();
   return true;
};
__touchLayer.onRelease = function() {
   __touchFeedback._visible = false;
   return true;
};
__touchLayer.onReleaseOutside = function() {
   __touchFeedback._visible = false;
   return true;
};

setInterval(function(){
   if(__touchFeedback._visible && getTimer() - __touchTimer > 150) {
      __touchFeedback._visible = false;
   }
}, 50);

// Disable context menu
var cm = new ContextMenu();
cm.hideBuiltInItems();
_root.menu = cm;

// ============================================
// BOOT
// ============================================
var __started = false;
function __boot() { if(__started) return; __started = true; showAt(0); }
setInterval(__boot, 800);