param([string]$Swf, [string]$Out, [int]$N = 18, [int]$Cols = 6, [int]$CellW = 480, [int]$CellH = 272, [int]$Wait = 8, [int]$Step = 900)
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class RT{
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int ht,uint f);
 [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 public struct RECT{public int L,T,R,B;}
}
'@
[RT]::SetProcessDPIAware()|Out-Null
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms
$dst='C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process ruffle -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300
$err=Join-Path $dst ("work2\rf_tour.err.txt")
Remove-Item $err -ErrorAction SilentlyContinue
$p=Start-Process -FilePath (Join-Path $dst 'ruffle_win\ruffle.exe') -ArgumentList @($Swf,'--width','480','--height','272') -WorkingDirectory $dst -RedirectStandardError $err -PassThru
Start-Sleep -Seconds $Wait
$h=$p.MainWindowHandle
if($h -eq [IntPtr]::Zero){"NO RUFFLE";exit 1}
[RT]::SetWindowPos($h,[IntPtr](-1),40,40,$CellW,$CellH,0x0040)|Out-Null
Start-Sleep -Milliseconds 500
try { [Microsoft.VisualBasic.Interaction]::AppActivate($p.Id) } catch {}
[RT]::SetForegroundWindow($h)|Out-Null
Start-Sleep -Milliseconds 400
$r=New-Object RT+RECT
[RT]::GetWindowRect($h,[ref]$r)|Out-Null
$rows=[math]::Ceiling($N/$Cols)
$grid=New-Object System.Drawing.Bitmap ($CellW*$Cols),($CellH*$rows)
$gg=[System.Drawing.Graphics]::FromImage($grid)
$gg.Clear([System.Drawing.Color]::Black)
for($i=0;$i -lt $N;$i++){
  $tmp=New-Object System.Drawing.Bitmap $CellW,$CellH
  $tg=[System.Drawing.Graphics]::FromImage($tmp)
  try { $tg.CopyFromScreen($r.L,$r.T,0,0,(New-Object System.Drawing.Size $CellW,$CellH)) } catch {}
  $tg.Dispose()
  $col=$i % $Cols; $row=[math]::Floor($i/$Cols)
  $gg.DrawImage($tmp,$col*$CellW,$row*$CellH)
  $tmp.Dispose()
  [System.Windows.Forms.SendKeys]::SendWait("{RIGHT}")
  Start-Sleep -Milliseconds $Step
}
$gg.Dispose()
$grid.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$grid.Dispose()
try { $p.Kill() } catch {}
Start-Sleep -Milliseconds 300
"grid saved $Out ($N frames, $Cols cols)"
if(Test-Path $err){ $e=Get-Content -LiteralPath $err -Raw; if($e.Trim().Length -gt 0){ "==== ERR ===="; $e } else { "no stderr" } }
