param([string]$Swf,[string]$Out,[string]$Dsp,[string]$Cmd='',[int]$Wait=7)
Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class RC{
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int ht,uint f);
 [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
 [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
 public struct RECT{public int L,T,R,B;}
 public struct POINT{public int X,Y;}
}
'@
[RC]::SetProcessDPIAware()|Out-Null
$dst='C:\Users\lukeh\AppData\Local\Temp\opencode\gavn'
Get-Process ruffle -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300
$a=@($Swf,'--width','480','--height','272','--no-gui',('-PgvDsp='+$Dsp),'-PgvHud=1')
if($Cmd -ne ''){ $a += ('-PgvCmd='+$Cmd) }
$p=Start-Process -FilePath (Join-Path $dst 'ruffle_win\ruffle.exe') -ArgumentList $a -WorkingDirectory $dst -PassThru
Start-Sleep -Seconds $Wait
$h=$p.MainWindowHandle
if($h -eq [IntPtr]::Zero){ "NO RUFFLE WINDOW"; exit 1 }
[RC]::SetWindowPos($h,[IntPtr](-1),30,30,0,0,0x0041)|Out-Null
Start-Sleep -Milliseconds 800
$cr=New-Object RC+RECT;[RC]::GetClientRect($h,[ref]$cr)|Out-Null
$pt=New-Object RC+POINT;$pt.X=0;$pt.Y=0;[RC]::ClientToScreen($h,[ref]$pt)|Out-Null
$w=$cr.R-$cr.L;$ht=$cr.B-$cr.T
Add-Type -AssemblyName System.Drawing
$bmp=New-Object System.Drawing.Bitmap $w,$ht
$g=[System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($pt.X,$pt.Y,0,0,(New-Object System.Drawing.Size $w,$ht))
$g.Dispose()
$bmp.Save($Out,[System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
try{$p.Kill()}catch{}
"OK $([System.IO.Path]::GetFileName($Out)) dsp=$Dsp cmd=$Cmd client=$w x $ht"
