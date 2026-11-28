param([string]$Swf,[string]$OutDir,[int]$Wait=8)
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class CK{
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int ht,uint f);
 [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 [DllImport("user32.dll")] public static extern bool SetCursorPos(int x,int y);
 [DllImport("user32.dll")] public static extern void mouse_event(uint f,uint dx,uint dy,uint d,IntPtr e);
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

function SaveShot([string]$path){
  $b=New-Object System.Drawing.Bitmap 480,272
  $g=[System.Drawing.Graphics]::FromImage($b)
  $g.CopyFromScreen($pt.X,$pt.Y,0,0,(New-Object System.Drawing.Size 480,272))
  $g.Dispose()
  $b.Save($path,[System.Drawing.Imaging.ImageFormat]::Png)
  $b.Dispose()
}
function ClickAt([int]$x,[int]$y){
  [CK]::SetCursorPos($pt.X+$x,$pt.Y+$y)|Out-Null
  Start-Sleep -Milliseconds 150
  [CK]::mouse_event(0x0002,0,0,0,[IntPtr]::Zero)
  Start-Sleep -Milliseconds 110
  [CK]::mouse_event(0x0004,0,0,0,[IntPtr]::Zero)
}

$names=@('am','fm','disc','usb','ipod','bt','aux')
$ys=@(23,62,101,140,179,218,253)
$files=New-Object System.Collections.ArrayList
$s0=Join-Path $OutDir 'seq_00_start.png'; SaveShot $s0; [void]$files.Add($s0)
for($i=0;$i -lt $names.Count;$i++){
  ClickAt 18 $ys[$i]
  Start-Sleep -Milliseconds 1600
  $f=Join-Path $OutDir ("seq_{0:D2}_{1}.png" -f ($i+1),$names[$i])
  SaveShot $f; [void]$files.Add($f)
}
$W=480;$H=272;$Cols=2
$rows=[math]::Ceiling($files.Count/$Cols)
$grid=New-Object System.Drawing.Bitmap ($W*$Cols),($H*$rows)
$gg=[System.Drawing.Graphics]::FromImage($grid); $gg.Clear([System.Drawing.Color]::Black)
for($i=0;$i -lt $files.Count;$i++){
  $img=[System.Drawing.Image]::FromFile($files[$i])
  $c=$i%$Cols;$r=[math]::Floor($i/$Cols)
  $gg.DrawImage($img,$c*$W,$r*$H)
  $img.Dispose()
}
$gg.Dispose()
$grid.Save((Join-Path $OutDir 'clickseq.png'),[System.Drawing.Imaging.ImageFormat]::Png)
$grid.Dispose()
try{$p.Kill()}catch{}
'clickseq done'

