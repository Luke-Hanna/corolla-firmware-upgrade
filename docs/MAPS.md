# Map data recovery

The old FAT32 partition image
`/home/lukeh/Downloads/sda1-001.img` still contains deleted North American
iGO/Navteq map files as orphan directory entries.

The map directory bytes start at file offset `0x3ec8000`. Important entries:

| Entry | Size | Notes |
|-------|------|-------|
| `BASEMAP.FBL` | 5,090,651 | base map |
| `CANADA.FBL` | 65,239,242 | Canada |
| `NORTHA~1.HNR` .. `NORTHA~4.HNR` | varies | navteq road/history data |
| `USA_*.FBL` | many | US states |

The payload is high entropy, consistent with compressed or encrypted iGO map
data. The card has no Australian maps.

## Recover with sleuthkit

`fls` can enumerate the orphan directory without needing the FAT chain:

```sh
fls -o 0 -r -p -d /home/lukeh/Downloads/sda1-001.img
```

It lists entries such as:

```text
r/r * 2028806:	$OrphanFiles/BASEMAP.FBL
r/r * 2028808:	$OrphanFiles/CANADA.FBL
```

Recover a single file:

```sh
icat -r -o 0 /home/lukeh/Downloads/sda1-001.img 2028806 > BASEMAP.FBL
```

Or recover all orphan files:

```sh
scripts/recover-maps.sh /home/lukeh/Downloads/sda1-001.img workspace/extracted/maps
```

The script uses `-r` so `icat` follows the deleted-file slack/recovery path.

## Compatibility caution

These are North American iGO `.FBL`/`.HNR` files. They are useful for format
research and recovery, but they are not a source of Australian maps. Do not
assume an arbitrary iGO map package will load with this navigation binary.
