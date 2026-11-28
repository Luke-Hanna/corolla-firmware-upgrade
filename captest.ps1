param([string]$Swf, [string]$OutPrefix, [int]$Wait = 5)
$dst='C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process flashplayer_win -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300
$p=Start-Process -FilePath (Join-Path $dst 'flashplayer_win.exe') -ArgumentList $Swf -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds $Wait
Add-Type -TypeDefinition @'
using System;using System.Text;using System.Runtime.InteropServices;
public class CT{
 public delegate bool EnumProc(IntPtr h, IntPtr l);
 [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr l);
 [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr p, EnumProc cb, IntPtr l);
 [DllImport("user32.dll")] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int ht,uint f);
 [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
 [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr hdc, uint f);
 [DllImport("user32.dll")] public static extern IntPtr GetWindowDC(IntPtr h);
 [DllImport("user32.dll")] public static extern int ReleaseDC(IntPtr h, IntPtr dc);
 [DllImport("gdi32.dll")] public static extern bool BitBlt(IntPtr d,int x,int y,int w,int h,IntPtr s,int sx,int sy,int rop);
 public struct RECT{public int L,T,R,B;}
 public static IntPtr Find(){ IntPtr f=IntPtr.Zero; EnumWindows((h,l)=>{var c=new StringBuilder(128);GetClassName(h,c,128);if(c.ToString()=="ShockwaveFlash"){f=h;return false;}return true;},IntPtr.Zero); return f; }
 public static string Children(IntPtr p){ var sb=new StringBuilder(); EnumChildWindows(p,(h,l)=>{var c=new StringBuilder(128);GetClassName(h,c,128); RECT r; GetWindowRect(h,out r); sb.AppendLine(string.Format("child 0x{0:X} cls={1} rect={2},{3},{4},{5}",h.ToInt64(),c.ToString(),r.L,r.T,r.R,r.B)); return true;},IntPtr.Zero); return sb.ToString(); }
}
'@
Add-Type -AssemblyName System.Drawing
$h=[CT]::Find()
if($h -eq [IntPtr]::Zero){"NOFLASH";exit 1}
[CT]::SetWindowPos($h,[IntPtr](-1),100,100,520,360,0x0040)|Out-Null
Start-Sleep -Milliseconds 800
$r=New-Object CT+RECT
[CT]::GetWindowRect($h,[ref]$r)|Out-Null
$w=$r.R-$r.L;$ht=$r.B-$r.T
"window rect $($r.L),$($r.T),$w,$ht"
[CT]::Children($h)
$flags=@(0,1,2)
foreach($f in $flags){
  $bmp=New-Object System.Drawing.Bitmap $w,$ht
  $g=[System.Drawing.Graphics]::FromImage($bmp); $dc=$g.GetHdc()
  $ok=[CT]::PrintWindow($h,$dc,[uint32]$f)
  $g.ReleaseHdc($dc); $g.Dispose()
  $bmp.Save("$OutPrefix.pw$f.png",[System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
  "printwindow flag $f = $ok -> $OutPrefix.pw$f.png"
}
$bmp=New-Object System.Drawing.Bitmap $w,$ht
$g=[System.Drawing.Graphics]::FromImage($bmp); $dc=$g.GetHdc()
$sdc=[CT]::GetWindowDC($h)
$ok=[CT]::BitBlt($dc,0,0,$w,$ht,$sdc,0,0,0x00CC0020)
[CT]::ReleaseDC($h,$sdc)|Out-Null
$g.ReleaseHdc($dc); $g.Dispose()
$bmp.Save("$OutPrefix.bitblt.png",[System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
"bitblt = $ok -> $OutPrefix.bitblt.png"
