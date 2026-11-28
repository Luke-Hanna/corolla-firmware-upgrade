param([string]$Swf, [string]$Prefix, [int]$WaitMs = 900)
$dst = 'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process flashplayer_win -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 400
$p = Start-Process -FilePath (Join-Path $dst 'flashplayer_win.exe') -ArgumentList $Swf -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds 3
if (-not ('CapT' -as [type])) {
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class CapT{
 [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h,int x,int y,int w,int ht,bool r);
 [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h,int n);
 [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr hdc, uint f);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
}
'@
}
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms
$h = $p.MainWindowHandle
[CapT]::ShowWindow($h,9) | Out-Null
[CapT]::MoveWindow($h,0,0,496,331,$true) | Out-Null
[CapT]::SetForegroundWindow($h) | Out-Null
Start-Sleep -Milliseconds 1500
function Shot([string]$name){
  $bmp = New-Object System.Drawing.Bitmap 496,331
  $g = [System.Drawing.Graphics]::FromImage($bmp); $hdc = $g.GetHdc()
  [CapT]::PrintWindow($h,$hdc,2) | Out-Null
  $g.ReleaseHdc($hdc); $g.Dispose()
  $bmp.Save("$dst\${Prefix}_$name.png",[System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
}
function Nav([int]$n){ [CapT]::SetForegroundWindow($h) | Out-Null; [System.Windows.Forms.SendKeys]::SendWait("{$script:dirTxt $n}"); Start-Sleep -Milliseconds $WaitMs }
# use RIGHT repeatedly
$script:dirTxt = "RIGHT"
Shot "start"
# move to index 29 (Bluetooth Telephone)
[CapT]::SetForegroundWindow($h) | Out-Null; [System.Windows.Forms.SendKeys]::SendWait("{RIGHT 29}"); Start-Sleep -Milliseconds 1500; Shot "bt_tel"
# to 49 (Agree): +20
[System.Windows.Forms.SendKeys]::SendWait("{RIGHT 20}"); Start-Sleep -Milliseconds 1500; Shot "agree"
# to 51 (Sound Setting): +2
[System.Windows.Forms.SendKeys]::SendWait("{RIGHT 2}"); Start-Sleep -Milliseconds 1500; Shot "sound"
# to 57 (Security): +6
[System.Windows.Forms.SendKeys]::SendWait("{RIGHT 6}"); Start-Sleep -Milliseconds 1500; Shot "security"
"done pid=$($p.Id)"
