param([string]$In,[string]$Out,[int]$X,[int]$Y,[int]$W,[int]$H,[int]$S=5)
Add-Type -AssemblyName System.Drawing
$src=[System.Drawing.Image]::FromFile($In)
$crop=New-Object System.Drawing.Bitmap $W,$H
$cg=[System.Drawing.Graphics]::FromImage($crop)
$cg.DrawImage($src,(New-Object System.Drawing.Rectangle 0,0,$W,$H),(New-Object System.Drawing.Rectangle $X,$Y,$W,$H),[System.Drawing.GraphicsUnit]::Pixel)
$cg.Dispose()
$big=New-Object System.Drawing.Bitmap ($W*$S),($H*$S)
$bg=[System.Drawing.Graphics]::FromImage($big)
$bg.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
$bg.PixelOffsetMode=[System.Drawing.Drawing2D.PixelOffsetMode]::Half
$bg.DrawImage($crop,0,0,($W*$S),($H*$S))
$bg.Dispose()
$big.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$big.Dispose();$crop.Dispose();$src.Dispose()
"crop saved $Out"
