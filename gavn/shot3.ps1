param([string]$Swf, [string]$Out, [int]$Wait = 5)
$dst = 'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process flashplayer_win -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 400
$p = Start-Process -FilePath (Join-Path $dst 'flashplayer_win.exe') -ArgumentList $Swf -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds $Wait
Add-Type -TypeDefinition @'
using System;using System.Text;using System.Runtime.InteropServices;
public class PCap{
 public delegate bool EnumProc(IntPtr h, IntPtr l);
 [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr l);
 [DllImport("user32.dll")] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
 [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr hdc, uint f);
 public struct RECT{public int L,T,R,B;}
 public static IntPtr FindFlash(){
   IntPtr found=IntPtr.Zero;
   EnumWindows((h,l)=>{
     var c=new StringBuilder(128); GetClassName(h,c,128);
     if(c.ToString()=="ShockwaveFlash"){ found=h; return false; }
     return true;
   }, IntPtr.Zero);
   return found;
 }
}
'@
Add-Type -AssemblyName System.Drawing
$h = [PCap]::FindFlash()
if ($h -eq [IntPtr]::Zero) { "no flash window"; exit 1 }
$r = New-Object PCap+RECT
[PCap]::GetWindowRect($h,[ref]$r) | Out-Null
$w = $r.R - $r.L; $ht = $r.B - $r.T
$bmp = New-Object System.Drawing.Bitmap $w,$ht
$g = [System.Drawing.Graphics]::FromImage($bmp)
$hdc = $g.GetHdc()
$ok = [PCap]::PrintWindow($h,$hdc,2)
$g.ReleaseHdc($hdc)
$g.Dispose()
$bmp.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
"printwindow=$ok saved $Out hwnd=0x$($h.ToInt64().ToString('X')) rect=$($r.L),$($r.T),$w,$ht"
