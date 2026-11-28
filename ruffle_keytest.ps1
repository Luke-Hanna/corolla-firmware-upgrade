param([string]$Swf,[string]$Dsp="1",[int]$Wait=7,[int]$N=5)
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class RK{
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
[RK]::SetProcessDPIAware()|Out-Null
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms
$dst='C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process ruffle -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300
$p=Start-Process -FilePath (Join-Path $dst 'ruffle_win\ruffle.exe') -ArgumentList @($Swf,'--width','480','--height','272','--no-gui',('-PgvDsp='+$Dsp),'-PgvHud=1') -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds $Wait
$h=$p.MainWindowHandle
if($h -eq [IntPtr]::Zero){"NO WIN";exit 1}
[RK]::SetWindowPos($h,[IntPtr](-1),30,30,0,0,0x0041)|Out-Null
Start-Sleep -Milliseconds 600
try{[Microsoft.VisualBasic.Interaction]::AppActivate($p.Id)}catch{}
[RK]::SetForegroundWindow($h)|Out-Null
$cr=New-Object RK+RECT;[RK]::GetClientRect($h,[ref]$cr)|Out-Null
$pt=New-Object RK+POINT;$pt.X=0;$pt.Y=0;[RK]::ClientToScreen($h,[ref]$pt)|Out-Null
[RK]::SetCursorPos($pt.X+240,$pt.Y+136)|Out-Null
[RK]::mouse_event(0x0002,0,0,0,[IntPtr]::Zero)
[RK]::mouse_event(0x0004,0,0,0,[IntPtr]::Zero)
Start-Sleep -Milliseconds 400
function Shot($path){
  $b=New-Object System.Drawing.Bitmap 480,272
  $g=[System.Drawing.Graphics]::FromImage($b)
  $g.CopyFromScreen($pt.X,$pt.Y,0,0,(New-Object System.Drawing.Size 480,272))
  $g.Dispose();$b.Save($path,[System.Drawing.Imaging.ImageFormat]::Png);$b.Dispose()
}
$o=Join-Path $dst 'work2\keytest'
New-Item -ItemType Directory -Force -Path $o|Out-Null
Shot "$o\k0.png"
for($i=1;$i -le $N;$i++){
  [System.Windows.Forms.SendKeys]::SendWait("{PGDN}")
  Start-Sleep -Milliseconds 700
  Shot "$o\k$i.png"
}
Get-ChildItem "$o\k*.png" | ForEach-Object { $_.Name + " " + (Get-FileHash $_.FullName).Hash.Substring(0,12) }
try{$p.Kill()}catch{}


