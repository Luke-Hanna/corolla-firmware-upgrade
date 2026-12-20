#!/usr/bin/env python3
"""Update a head-unit SD card by writing only the 4 MiB chunks that changed.

A card image is ~3.7 GB but a new release changes a few MB (MM.DAT, the FAT,
version stamps). Writing the whole image, backing it up and reading it back
took ~25 minutes; this takes about a minute:

  1. diff the new image against the image last written to this card
     (chunk hashes are cached next to each image in <image>.chunks);
  2. read those chunks from the card and require them to equal the last
     image, so nothing the tool does not know about is overwritten;
  3. save those chunks (with their offsets) as the backup;
  4. write them, then read them back and compare.

If step 2 finds a difference, nothing is written: use a full write instead.

Safety: the device must be exactly the image's size (the 3.7 GB card, never
another disk) and must not be mounted.

  sudo python3 tools/sdwrite.py --device /dev/sde --last build/card-0830.img \\
       --image build/card-0831.img --backup ~/toyota-sd-backup/sd-before-0831.chunks
  restore:  sudo python3 tools/sdwrite.py --device /dev/sde --restore <backup>
"""
import argparse
import hashlib
import json
import os
import struct
import sys

CHUNK = 4 << 20
MAGIC = b"SDCHUNK1"


def chunk_hashes(path):
    """sha1 per chunk, cached in <path>.chunks (keyed by size and mtime)."""
    st = os.stat(path)
    cache = path + ".chunks"
    key = [st.st_size, int(st.st_mtime)]
    try:
        with open(cache) as f:
            c = json.load(f)
        if c.get("key") == key and c.get("chunk") == CHUNK:
            return c["sha1"]
    except (OSError, ValueError):
        pass
    out = []
    with open(path, "rb") as f:
        while True:
            b = f.read(CHUNK)
            if not b:
                break
            out.append(hashlib.sha1(b).hexdigest())
    try:
        with open(cache, "w") as f:
            json.dump({"key": key, "chunk": CHUNK, "sha1": out}, f)
    except OSError:
        pass
    return out


def device_size(dev):
    with open(dev, "rb") as f:
        return f.seek(0, 2)


def check_device(dev, size):
    if not dev.startswith("/dev/") and not os.path.isfile(dev):
        sys.exit("refusing: %s is not a device" % dev)
    have = device_size(dev)
    if have != size:
        sys.exit("refusing: %s is %d bytes, the image is %d (wrong device?)" % (dev, have, size))
    name = os.path.basename(os.path.realpath(dev))
    with open("/proc/mounts") as f:
        for line in f:
            if os.path.basename(line.split()[0]).startswith(name) and line.startswith("/dev/"):
                sys.exit("refusing: %s is mounted (%s)" % (dev, line.split()[1]))


def read_at(f, off, n):
    f.seek(off)
    return f.read(n)


def update(a):
    size = os.path.getsize(a.image)
    if os.path.getsize(a.last) != size:
        sys.exit("the two images differ in size")
    check_device(a.device, size)
    print("hashing images (cached after the first time)...", flush=True)
    new_h, last_h = chunk_hashes(a.image), chunk_hashes(a.last)
    todo = [i for i, (n, l) in enumerate(zip(new_h, last_h)) if n != l]
    print("%d of %d chunks changed (%.0f MB)" % (len(todo), len(new_h), len(todo) * CHUNK / 1e6), flush=True)
    if not todo:
        print("nothing to write")
        return

    with open(a.device, "r+b", buffering=0) as dev, open(a.image, "rb") as new, open(a.last, "rb") as last:
        old = {}
        for i in todo:
            off = i * CHUNK
            card = read_at(dev, off, CHUNK)
            if card != read_at(last, off, CHUNK):
                sys.exit("card chunk at %d MB is not what %s wrote: nothing written; do a full write"
                         % (off >> 20, os.path.basename(a.last)))
            old[i] = card
        print("card matches %s in every chunk to change" % os.path.basename(a.last), flush=True)

        with open(a.backup, "wb") as b:
            b.write(MAGIC + struct.pack("<QI", size, len(old)))
            for i, data in old.items():
                b.write(struct.pack("<QI", i * CHUNK, len(data)) + data)
        print("backup of those chunks: %s" % a.backup, flush=True)

        for i in todo:
            dev.seek(i * CHUNK)
            dev.write(read_at(new, i * CHUNK, CHUNK))
        os.fsync(dev.fileno())
        # drop cached pages so the read-back comes from the card itself
        os.posix_fadvise(dev.fileno(), 0, 0, os.POSIX_FADV_DONTNEED)
        for i in todo:
            if read_at(dev, i * CHUNK, CHUNK) != read_at(new, i * CHUNK, CHUNK):
                sys.exit("VERIFY FAILED at %d MB: restore with --restore %s" % ((i * CHUNK) >> 20, a.backup))
    print("written and verified: card now equals %s" % os.path.basename(a.image))


def restore(a):
    with open(a.restore, "rb") as b:
        if b.read(8) != MAGIC:
            sys.exit("not a chunk backup")
        size, n = struct.unpack("<QI", b.read(12))
        check_device(a.device, size)
        with open(a.device, "r+b", buffering=0) as dev:
            for _ in range(n):
                off, ln = struct.unpack("<QI", b.read(12))
                data = b.read(ln)
                dev.seek(off)
                dev.write(data)
            os.fsync(dev.fileno())
    print("restored %d chunks" % n)


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--device", required=True)
    p.add_argument("--image")
    p.add_argument("--last")
    p.add_argument("--backup")
    p.add_argument("--restore")
    a = p.parse_args()
    if a.restore:
        restore(a)
    elif a.image and a.last and a.backup:
        update(a)
    else:
        p.error("give --image, --last and --backup (or --restore)")


if __name__ == "__main__":
    main()
