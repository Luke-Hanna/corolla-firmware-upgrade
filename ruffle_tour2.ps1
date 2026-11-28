param([string]$Swf,[string]$Out,[int]$N=98,[int]$Cols=7,[int]$CellW=480,[int]$CellH=272,[int]$Wait=9,[int]$Step=800,[string]$Start="1")
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class RT{
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int ht,uint f);
 [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
 [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 public struct RECT{public int L,T,R,B;}
 public struct POINT{public int X,Y;}
}
'@
[RT]::SetProcessDPIAware()|Out-Null
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms
$dst='C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process ruffle -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300
$err=Join-Path $dst ("work2\rf_tour2.err.txt")
Remove-Item $err -ErrorAction SilentlyContinue
$args2=@($Swf,'--width','480','--height','272','--no-gui',('-PgvDsp='+$Start),'-PgvHud=1')
$p=Start-Process -FilePath (Join-Path $dst 'ruffle_win\ruffle.exe') -ArgumentList $args2 -WorkingDirectory $dst -RedirectStandardError $err -PassThru
Start-Sleep -Seconds $Wait
$h=$p.MainWindowHandle
if($h -eq [IntPtr]::Zero){"NO RUFFLE";exit 1}
[RT]::SetWindowPos($h,[IntPtr](-1),20,20,0,0,0x0041)|Out-Null
Start-Sleep -Milliseconds 500
try { [Microsoft.VisualBasic.Interaction]::AppActivate($p.Id) } catch {}
[RT]::SetForegroundWindow($h)|Out-Null
Start-Sleep -Milliseconds 400
$rows=[math]::Ceiling($N/$Cols)
$grid=New-Object System.Drawing.Bitmap ($CellW*$Cols),($CellH*$rows)
$gg=[System.Drawing.Graphics]::FromImage($grid)
$gg.Clear([System.Drawing.Color]::Black)
$cr=New-Object RT+RECT
[RT]::GetClientRect($h,[ref]$cr)|Out-Null
$pt=New-Object RT+POINT
$pt.X=0;$pt.Y=0
[RT]::ClientToScreen($h,[ref]$pt)|Out-Null
$cw=$cr.R-$cr.L; $ch=$cr.B-$cr.T
for($i=0;$i -lt $N;$i++){
  $tmp=New-Object System.Drawing.Bitmap $cw,$ch
  $tg=[System.Drawing.Graphics]::FromImage($tmp)
  try { $tg.CopyFromScreen($pt.X,$pt.Y,0,0,(New-Object System.Drawing.Size $cw,$ch)) } catch {}
  $tg.Dispose()
  $col=$i % $Cols; $row=[math]::Floor($i/$Cols)
  $gg.DrawImage($tmp,$col*$CellW,$row*$CellH,(New-Object System.Drawing.Rectangle 0,0,$cw,$ch),[System.Drawing.GraphicsUnit]::Pixel)
  $tmp.Dispose()
  [System.Windows.Forms.SendKeys]::SendWait("{PGDN}")
  Start-Sleep -Milliseconds $Step
}
$gg.Dispose()
$grid.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$grid.Dispose()
try { $p.Kill() } catch {}
Start-Sleep -Milliseconds 300
"grid saved $Out ($N frames, $Cols cols, client ${cw}x${ch})"
if(Test-Path $err){ $e=Get-Content -LiteralPath $err -Raw; if($e.Trim().Length -gt 0){ "==== ERR ===="; $e } else { "no stderr" } }


