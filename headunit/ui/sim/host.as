// ============================================================================
//  Desktop only: stand-ins for the head unit's host objects. build.py puts
//  this right after 00-core.as in the simulator and test movies; the car
//  movie never contains it.
// ============================================================================

SIM = true;
_global.SIM_sent = [];          // every MFExt.command, as "bid" or "bid,0"

_global.MFExt = new Object();
_global.MFExt.command = function ()
{
   var s = String(arguments[0]);
   if (arguments.length > 1) s = s + "," + arguments[1];
   _global.SIM_sent.push(s);
   if (typeof _root.SIM_native == "function") _root.SIM_native(String(arguments[0]), arguments.length);
};
_global.MFExt.doGC = function () {};

_global.ExtendedEvents = new Object();
function SIM_make_events()
{
   var names = ["Com", "Aud", "Fm", "Am", "Cd", "Bta", "Alt", "Msg", "Bkm", "AgrTop", "AgrLna", "AgrLe1", "AgrLe2",
      "AgrSde", "AgrVup", "HfTel", "HfDin", "HfHst", "HfPbl", "HfOdl", "HfRcv", "HfMsg", "HfDmn", "HfCon", "HfPas",
      "HfDbs", "HfCnf", "InTop", "InBlt", "Picture", "Pic", "Sud"];
   for (var i = 0; i < names.length; i++)
   {
      var o = new Object();
      AsBroadcaster.initialize(o);
      _global.ExtendedEvents["fav_com_StsUpd" + names[i]] = o;
   }
   var v = new Object();
   AsBroadcaster.initialize(v);
   _global.ExtendedEvents.fav_com_VolCtl = v;
}
SIM_make_events();

// fire a native event: SIM_fire("Bta", [24, "Song", 25, "Artist"], 78)
// fields: index, value pairs; the other arguments are ""
function SIM_fire(name, fields, count)
{
   var a = [];
   for (var i = 0; i < count; i++) a.push("");
   for (var k = 0; k + 1 < fields.length; k += 2) a[fields[k]] = String(fields[k + 1]);
   var src = name == "VolCtl" ? _global.ExtendedEvents.fav_com_VolCtl : _global.ExtendedEvents["fav_com_StsUpd" + name];
   src.broadcastMessage.apply(src, ["onEvent"].concat(a));
}
