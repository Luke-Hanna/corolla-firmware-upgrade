Add-Type -TypeDefinition @'
using System;using System.Runtime.InteropServices;
public class CS{
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
 [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
 [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 public struct RECT{public int L,T,R,B;}
 public struct POINT{public int X,Y;}
}
'@
[CS]::SetProcessDPIAware()|Out-Null
Add-Type -AssemblyName System.Drawing
$p=Get-Process ruffle -ErrorAction Stop | Select-Object -First 1
$h=$p.MainWindowHandle
[CS]::SetForegroundWindow($h)|Out-Null
Start-Sleep -Milliseconds 400
$cr=New-Object CS+RECT;[CS]::GetClientRect($h,[ref]$cr)|Out-Null
$pt=New-Object CS+POINT;$pt.X=0;$pt.Y=0;[CS]::ClientToScreen($h,[ref]$pt)|Out-Null
$w=$cr.R-$cr.L;$ht=$cr.B-$cr.T
$b=New-Object System.Drawing.Bitmap $w,$ht
$g=[System.Drawing.Graphics]::FromImage($b)
$g.CopyFromScreen($pt.X,$pt.Y,0,0,(New-Object System.Drawing.Size $w,$ht))
$g.Dispose()
$b.Save('C:\Users\lukeh\AppData\Local\Temp\opencode\gavn\work2\live.png',[System.Drawing.Imaging.ImageFormat]::Png)
$b.Dispose()
"captured $w x $ht"
