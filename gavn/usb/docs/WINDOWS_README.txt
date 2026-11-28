# Toyota GAVN Windows Simulator Package

## What's Included
- `flashplayer_win.exe` — Adobe Flash Player 32 projector (Windows)
- `swf/Contents_10GAVN_mod.swf` — Custom SWF with your edits
- `swf/scripts/frame_1/DoAction.as` — Editable strings (open in any text editor)
- `tools/ffdec/ffdec.sh` — JPEXS decompiler (Linux only, for rebuilding)
- `DATs/MM.DAT` — Modified MM.DAT with custom SWF
- `original-swf/Contents_10GAVN.swf` — Original SWF (backup)

## Quick Test on Windows

### 1. Test the Custom SWF
```
flashplayer_win.exe Contents_10GAVN_mod.swf
```
You'll see the actual Toyota UI (480×272). Navigate menus — look for:
- `>>> CUSTOM FIRMWARE v1.0 <<<` (Opening screen)
- `>>> CUSTOM BLUETOOTH <<<` (Bluetooth Audio screen)
- `>>> CUSTOM SECURITY <<<` (Security screen)

### 2. Make Your Own Changes
1. Edit `swf/scripts/frame_1/DoAction.as` in Notepad/Notepad++
2. Change strings like:
   ```actionscript
   var STR_FRAME_OPNG = ">>> MY CUSTOM TEXT <<<";
   var STR_FRAME_BTA = ">>> MY BLUETOOTH <<<";
   var STR_FRAME_SEC = ">>> MY SECURITY <<<";
   ```
3. Save the file.

### 3. Rebuild the SWF (on Linux)
You need Linux + JPEXS to recompile. On your Linux boot:
```bash
cd /path/to/toyota-gavn
tools/ffdec/ffdec.sh -importScript swf-src/Contents_10GAVN.swf swf/Contents_10GAVN_mod.swf swf/scripts
```
Then copy the new `Contents_10GAVN_mod.swf` back to Windows to test.

### 4. Full Firmware Build (Linux only)
```bash
# Replace SWF in MM.DAT
python3 tools/gavn.py replace workspace/build/DATs/MM.DAT Contents_10GAVN.swf workspace/build/swf/Contents_10GAVN_mod.swf -o workspace/build/DATs/MM.DAT

# Build SD card image
make card

# Flash to SD card (when at car)
sudo dd if=workspace/build/gavn-custom.img of=/dev/sdX bs=4M conv=fsync status=progress
```

## Key Files
| File | Purpose |
|------|---------|
| `swf/scripts/frame_1/DoAction.as` | Main string table — edit this |
| `swf/Contents_10GAVN_mod.swf` | Test this on Windows |
| `flashplayer_win.exe` | Run on Windows to see UI |
| `tools/gavn.py` | Python tool for DAT manipulation |
| `workspace/build/gavn-custom.img` | Pre-built SD image (copy to Linux to flash) |

## Custom Strings Currently In SWF
- `STR_FRAME_OPNG = ">>> CUSTOM FIRMWARE v1.0 <<<"`
- `STR_FRAME_BTA = ">>> CUSTOM BLUETOOTH <<<"`
- `STR_FRAME_SEC = ">>> CUSTOM SECURITY <<<"`

## To Restore Original Firmware
On Linux:
```bash
sudo dd if=/home/lukeh/toyota-sd-backup/sd-original.img of=/dev/sdX bs=4M conv=fsync status=progress
```

## Notes
- The purple background (`0xFF00FF`) is normal — UI elements render on top on the real head unit
- `MFExt` native calls only work on the head unit; Windows Flash Player shows the UI but native features (Bluetooth, GPS) won't function
- Fonts render correctly on Windows (has Tahoma/Japanese fonts)
- The car IS the ultimate simulator — 15s boot, exact behavior