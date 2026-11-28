param([string]$Swf, [string]$Out, [int]$Wait = 4)
$dst = 'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process flashplayer_win -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 400
$p = Start-Process -FilePath (Join-Path $dst 'flashplayer_win.exe') -ArgumentList $Swf -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds $Wait
if (-not ('WinCap2' -as [type])) {
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class WinCap2{
 [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h,int x,int y,int w,int ht,bool r);
 [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h,int n);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr after,int x,int y,int w,int ht,uint f);
 [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
 public struct RECT{public int L,T,R,B;}
}
'@
}
Add-Type -AssemblyName System.Drawing
$h = $p.MainWindowHandle
[WinCap2]::ShowWindow($h,9) | Out-Null
[WinCap2]::MoveWindow($h,40,40,496,331,$true) | Out-Null
[WinCap2]::SetWindowPos($h,[IntPtr](-1),40,40,496,331,0x0040) | Out-Null
[WinCap2]::SetForegroundWindow($h) | Out-Null
Start-Sleep -Milliseconds 1500
$r = New-Object WinCap2+RECT
[WinCap2]::GetWindowRect($h,[ref]$r) | Out-Null
$w = $r.R - $r.L; $ht = $r.B - $r.T
$bmp = New-Object System.Drawing.Bitmap $w,$ht
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($r.L,$r.T,0,0,(New-Object System.Drawing.Size $w,$ht))
$g.Dispose()
$bmp.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
"shot saved $Out pid=$($p.Id) rect=$($r.L),$($r.T),$w,$ht"
