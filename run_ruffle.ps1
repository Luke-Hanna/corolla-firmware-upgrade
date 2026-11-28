param([string]$Swf, [int]$Seconds = 6, [string]$Tag = "run")
$dst='C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
$r=Join-Path $dst 'ruffle_win\ruffle.exe'
$out=Join-Path $dst ("work2\rf_$Tag.out.txt")
$err=Join-Path $dst ("work2\rf_$Tag.err.txt")
Remove-Item $out,$err -ErrorAction SilentlyContinue
$p=Start-Process -FilePath $r -ArgumentList @($Swf,'--width','480','--height','272') -WorkingDirectory $dst -RedirectStandardOutput $out -RedirectStandardError $err -PassThru
Start-Sleep -Seconds $Seconds
try { $p.Kill() } catch {}
Start-Sleep -Milliseconds 300
"==== STDOUT ===="
if(Test-Path $out){ Get-Content -LiteralPath $out -Raw }
"==== STDERR ===="
if(Test-Path $err){ Get-Content -LiteralPath $err -Raw }
