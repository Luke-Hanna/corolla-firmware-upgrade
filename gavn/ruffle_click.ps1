param([string]$Swf,[string]$OutDir,[int]$Wait=8)
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class CK{
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int ht,uint f);
 [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
 [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 [DllImport("user32.dll")] public static extern bool SetCursorPos(int x,int y);
 [DllImport("user32.dll")] public static extern void mouse_event(uint f,uint dx,uint dy,uint d,IntPtr e);
 public struct RECT{public int L,T,R,B;}
 public struct POINT{public int X,Y;}
}
'@
[CK]::SetProcessDPIAware()|Out-Null
Add-Type -AssemblyName System.Drawing
$dst='C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process ruffle -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300
$p=Start-Process -FilePath (Join-Path $dst 'ruffle_win\ruffle.exe') -ArgumentList @($Swf,'--width','480','--height','272','--no-gui','-PgvDsp=4','-PgvHud=1') -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds $Wait
$h=$p.MainWindowHandle
if($h -eq [IntPtr]::Zero){"NO WIN";exit 1}
[CK]::SetWindowPos($h,[IntPtr](-1),30,30,0,0,0x0041)|Out-Null
Start-Sleep -Milliseconds 700
[CK]::SetForegroundWindow($h)|Out-Null
$pt=New-Object CK+POINT;$pt.X=0;$pt.Y=0;[CK]::ClientToScreen($h,[ref]$pt)|Out-Null
function Click($x,$y){
  [CK]::SetCursorPos($pt.X+$x,$pt.Y+$y)|Out-Null
  Start-Sleep -Milliseconds 120
  [CK]::mouse_event(0x0002,0,0,0,[IntPtr]::Zero)
  Start-Sleep -Milliseconds 90
  [CK]::mouse_event(0x0004,0,0,0,[IntPtr]::Zero)
}
function Shot($name){
  $b=New-Object System.Drawing.Bitmap 480,272
  $g=[System.Drawing.Graphics]::FromImage($b)
  $g.CopyFromScreen($pt.X,$pt.Y,0,0,(New-Object System.Drawing.Size 480,272))
  $g.Dispose();$b.Save((Join-Path $OutDir $name),[System.Drawing.Imaging.ImageFormat]::Png);$b.Dispose()
}
Shot 'click_0_am.png'
Click 14 55
Start-Sleep -Milliseconds 900
Shot 'click_1_fm.png'
Click 14 246
Start-Sleep -Milliseconds 900
Shot 'click_2_aux.png'
Click 14 133
Start-Sleep -Milliseconds 900
Shot 'click_3_usb.png'
Click 14 94
Start-Sleep -Milliseconds 900
Shot 'click_4_disc.png'
try{$p.Kill()}catch{}
'clicks done'
