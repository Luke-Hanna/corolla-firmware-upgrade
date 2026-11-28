param([string]$Swf)
$dst = 'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process flashplayer_win -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 400
$p = Start-Process -FilePath (Join-Path $dst 'flashplayer_win.exe') -ArgumentList $Swf -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds 5
Add-Type -TypeDefinition @'
using System;using System.Text;using System.Runtime.InteropServices;using System.Collections.Generic;
public class WEnum{
 public delegate bool EnumProc(IntPtr h, IntPtr l);
 [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr l);
 [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
 [DllImport("user32.dll")] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll")] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
 public struct RECT{public int L,T,R,B;}
 public static List<string> List(){
   var res=new List<string>();
   EnumWindows((h,l)=>{
     var t=new StringBuilder(512); GetWindowText(h,t,512);
     var c=new StringBuilder(256); GetClassName(h,c,256);
     RECT r; GetWindowRect(h,out r);
     if(IsWindowVisible(h) && t.Length>0){
       res.Add(string.Format("0x{0:X} vis={1} cls={2} rect={3},{4},{5},{6} title={7}",
         h.ToInt64(), IsWindowVisible(h), c.ToString(), r.L, r.T, r.R, r.B, t.ToString()));
     }
     return true;
   }, IntPtr.Zero);
   return res;
 }
}
'@
"PID=$($p.Id) MainH=0x$($p.MainWindowHandle.ToInt64().ToString('X'))"
[WEnum]::List() | Where-Object { $_ -match 'Flash|Shockwave|Adobe' }
