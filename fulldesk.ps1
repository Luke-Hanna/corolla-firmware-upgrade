param([string]$Swf, [string]$Out, [int]$Wait = 6)
$dst = 'C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process flashplayer_win -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 400
$p = Start-Process -FilePath (Join-Path $dst 'flashplayer_win.exe') -ArgumentList $Swf -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds $Wait
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
$b = [System.Windows.Forms.SystemInformation]::VirtualScreen
$bmp = New-Object System.Drawing.Bitmap $b.Width,$b.Height
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($b.Left,$b.Top,0,0,(New-Object System.Drawing.Size $b.Width,$b.Height))
$g.Dispose()
$bmp.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
"desktop saved $Out size=$($b.Width)x$($b.Height)"
