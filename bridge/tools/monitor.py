#!/usr/bin/env python3
"""Watch the car-side board's USB console (it includes the phone side's log).

    python3 bridge/tools/monitor.py 30                       # watch 30 s
    python3 bridge/tools/monitor.py 20 --send "~status" --send "~avlog"
    python3 bridge/tools/monitor.py 10 --reset               # restart the car side first

Opening the port never resets the board unless --reset is given. Commands
(--send) go out one every --gap seconds, starting after the first gap.
"""
import argparse
import sys
import time

import serial


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("seconds", nargs="?", type=float, default=15)
    ap.add_argument("--port", default="/dev/ttyUSB0")
    ap.add_argument("--reset", action="store_true")
    ap.add_argument("--send", action="append", default=[])
    ap.add_argument("--gap", type=float, default=3)
    ap.add_argument("--log", help="also append everything to this file")
    a = ap.parse_args()

    s = serial.Serial()
    s.port, s.baudrate, s.timeout = a.port, 115200, 0.1
    s.dtr = s.rts = False
    s.open()
    if a.reset:
        s.rts = True
        time.sleep(0.1)
        s.rts = False
    log = open(a.log, "a") if a.log else None
    start = time.time()
    pending = list(a.send)
    next_send = start + a.gap
    while time.time() - start < a.seconds:
        if pending and time.time() >= next_send:
            cmd = pending.pop(0)
            print("\n>>> %s" % cmd, flush=True)
            s.write(cmd.encode() + b"\n")
            next_send += a.gap
        data = s.read(4096)
        if data:
            text = data.decode(errors="replace")
            sys.stdout.write(text)
            sys.stdout.flush()
            if log:
                log.write(text)
    if log:
        log.close()


if __name__ == "__main__":
    main()
