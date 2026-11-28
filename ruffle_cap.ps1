param([string]$Swf, [string]$Out, [int]$Wait = 7)
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class RC{
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int ht,uint f);
 [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
 public struct RECT{public int L,T,R,B;}
}
'@
[RC]::SetProcessDPIAware()|Out-Null
$dst='C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process ruffle -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300
$p=Start-Process -FilePath (Join-Path $dst 'ruffle_win\ruffle.exe') -ArgumentList @($Swf,'--width','480','--height','272') -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds $Wait
$h=$p.MainWindowHandle
if($h -eq [IntPtr]::Zero){ "NO RUFFLE WINDOW"; exit 1 }
[RC]::SetWindowPos($h,[IntPtr](-1),60,60,480,272,0x0040)|Out-Null
Start-Sleep -Milliseconds 800
$r=New-Object RC+RECT
[RC]::GetWindowRect($h,[ref]$r)|Out-Null
$w=$r.R-$r.L;$ht=$r.B-$r.T
Add-Type -AssemblyName System.Drawing
$bmp=New-Object System.Drawing.Bitmap $w,$ht
$g=[System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($r.L,$r.T,0,0,(New-Object System.Drawing.Size $w,$ht))
$g.Dispose()
$bmp.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
"OK $([System.IO.Path]::GetFileName($Out)) rect=$($r.L),$($r.T),$w,$ht"
