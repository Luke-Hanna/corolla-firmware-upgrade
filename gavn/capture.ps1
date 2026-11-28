param([string]$Swf, [string]$Out, [int]$Wait = 5)
Add-Type -TypeDefinition @'
using System;using System.Text;using System.Runtime.InteropServices;
public class DCap{
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
 public delegate bool EnumProc(IntPtr h, IntPtr l);
 [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr l);
 [DllImport("user32.dll")] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int ht,uint f);
 [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
 public struct RECT{public int L,T,R,B;}
 public static IntPtr Find(){ IntPtr f=IntPtr.Zero; EnumWindows((h,l)=>{var c=new StringBuilder(128);GetClassName(h,c,128);if(c.ToString()=="ShockwaveFlash"){f=h;return false;}return true;},IntPtr.Zero); return f; }
}
'@
[DCap]::SetProcessDPIAware() | Out-Null
$dst='C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process flashplayer_win -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300
$p=Start-Process -FilePath (Join-Path $dst 'flashplayer_win.exe') -ArgumentList $Swf -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds $Wait
Add-Type -AssemblyName System.Drawing
$h=[DCap]::Find()
if($h -eq [IntPtr]::Zero){"NOFLASH";exit 1}
[DCap]::SetWindowPos($h,[IntPtr](-1),60,60,520,360,0x0040)|Out-Null
Start-Sleep -Milliseconds 800
$r=New-Object DCap+RECT
[DCap]::GetWindowRect($h,[ref]$r)|Out-Null
$w=$r.R-$r.L;$ht=$r.B-$r.T
$bmp=New-Object System.Drawing.Bitmap $w,$ht
$g=[System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($r.L,$r.T,0,0,(New-Object System.Drawing.Size $w,$ht))
$g.Dispose()
$bmp.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
"OK $([System.IO.Path]::GetFileName($Out)) rect=$($r.L),$($r.T),$w,$ht"
