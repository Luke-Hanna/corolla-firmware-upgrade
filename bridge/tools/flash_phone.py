#!/usr/bin/env python3
"""Flash the phone-side board through the car-side board (USB stays on the car side).

The car-side firmware has a pass-through: on "~flashpeer <baud>" it holds the
phone side's GPIO0 low, pulses its EN so it starts in the ROM bootloader, and
relays bytes between USB and the link UART until "~~~BRIDGE-END~~~". This
script asks for that, offers the port to esptool on a local TCP socket (so
esptool never toggles DTR/RTS, which would reset the car side), runs esptool,
then ends the pass-through.

    python3 bridge/tools/flash_phone.py build/esp/phone          # app only
    python3 bridge/tools/flash_phone.py BUILD_DIR --full                  # + bootloader, partitions
"""
import argparse
import select
import socket
import subprocess
import sys
import threading
import time
from pathlib import Path

import serial

END_MARKER = b"~~~BRIDGE-END~~~"


def open_port(path):
    s = serial.Serial()
    s.port, s.baudrate, s.timeout = path, 115200, 0.1
    s.dtr = s.rts = False          # do not reset the car side on open
    s.open()
    return s


def images(build, full):
    build = Path(build)
    app = next(iter(sorted(build.glob("bridge-phone.bin"))), None)
    if app is None:
        sys.exit("no bridge-phone.bin in %s" % build)
    out = ["0x10000", str(app)]
    if full:
        out = ["0x1000", str(build / "bootloader" / "bootloader.bin"),
               "0x8000", str(build / "partition_table" / "partition-table.bin"),
               "0xe000", str(build / "ota_data_initial.bin")] + out
    for p in out[1::2]:
        if not Path(p).is_file():
            sys.exit("missing %s" % p)
    return out


def relay(ser, srv, stop):
    conn, _ = srv.accept()
    try:
        while not stop.is_set():
            r, _, _ = select.select([conn], [], [], 0.005)
            if r:
                data = conn.recv(4096)
                if not data:
                    break
                ser.write(data)
            n = ser.in_waiting
            if n:
                conn.sendall(ser.read(n))
    except OSError as e:
        sys.stderr.write("relay error: %r\n" % e)
    finally:
        conn.close()


def start_bridge(ser, baud):
    """Opening the port can reset the car side (its USB chip glitches DTR/RTS):
    keep asking until it has booted and answers."""
    req = ("\n~flashpeer %d\n" % baud).encode()
    buf, deadline = b"", time.time() + 45
    while b"#BRIDGE READY" not in buf and time.time() < deadline:
        if b"#bridge baud" not in buf:
            ser.write(req)
        end = time.time() + 1
        while time.time() < end and b"#BRIDGE READY" not in buf:
            data = ser.read(4096)
            buf = (buf + data)[-4096:]
            if b"#bridge baud" in data:
                ser.baudrate = baud       # the car side switches right after saying so
    if b"#BRIDGE READY" not in buf:
        sys.stderr.write(buf.decode(errors="replace")[-800:] + "\n")
        return False
    return True


def flash_once(port, baud, imgs, stub):
    ser = open_port(port)
    if not start_bridge(ser, baud):
        ser.close()
        return 1
    ser.timeout = 0
    srv = socket.socket()
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    stop = threading.Event()
    t = threading.Thread(target=relay, args=(ser, srv, stop), daemon=True)
    t.start()
    cmd = [sys.executable, "-m", "esptool", "--chip", "esp32", "--port", "socket://127.0.0.1:%d" % srv.getsockname()[1],
           "--before", "no-reset", "--after", "no-reset"]
    if not stub:
        cmd.append("--no-stub")        # the ROM loader copes better with the relay's timing
    rc = subprocess.call(cmd + ["write-flash"] + imgs)
    stop.set()
    t.join(2)
    srv.close()
    ser.timeout = 0.1
    ser.write(END_MARKER)
    ser.baudrate = 115200
    buf, end = b"", time.time() + 5
    while time.time() < end and b"#BRIDGE END" not in buf:
        buf += ser.read(4096)
    print("pass-through closed, phone side restarted" if b"#BRIDGE END" in buf else "warning: no #BRIDGE END")
    ser.close()
    return rc


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("build", help="the phone firmware's build folder")
    ap.add_argument("--port", default="/dev/ttyUSB0")
    ap.add_argument("--baud", type=int, default=115200)
    ap.add_argument("--full", action="store_true", help="also write bootloader, partition table and otadata")
    ap.add_argument("--stub", action="store_true", help="use esptool's stub loader (faster, less robust here)")
    ap.add_argument("--tries", type=int, default=3)
    a = ap.parse_args()
    imgs = images(a.build, a.full)
    rc = 1
    for attempt in range(1, a.tries + 1):
        print("--- attempt %d/%d at %d baud" % (attempt, a.tries, a.baud))
        rc = flash_once(a.port, a.baud, imgs, a.stub)
        if rc == 0:
            break
    sys.exit(rc)


if __name__ == "__main__":
    main()
