param([string]$Swf, [string]$Out)
$dst = 'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process flashplayer_win -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 400
$p = Start-Process -FilePath (Join-Path $dst 'flashplayer_win.exe') -ArgumentList $Swf -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds 3
if (-not ('WinCap' -as [type])) {
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class WinCap{
 [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h,int x,int y,int w,int ht,bool r);
 [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h,int n);
 [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr hdc, uint f);
}
'@
}
Add-Type -AssemblyName System.Drawing
$h = $p.MainWindowHandle
[WinCap]::ShowWindow($h,9) | Out-Null
[WinCap]::MoveWindow($h,40,40,496,331,$true) | Out-Null
Start-Sleep -Milliseconds 1500
$bmp = New-Object System.Drawing.Bitmap 496,331
$g = [System.Drawing.Graphics]::FromImage($bmp)
$hdc = $g.GetHdc()
[WinCap]::PrintWindow($h,$hdc,2) | Out-Null
$g.ReleaseHdc($hdc)
$g.Dispose()
$bmp.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
"shot saved $Out pid=$($p.Id)"
