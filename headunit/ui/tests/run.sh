#!/usr/bin/env bash
# Build the test movie and run it in Ruffle (a window opens for ~20 s).
# Exit status 0 only if every check passed.
#   RUFFLE=/path/to/ruffle  headunit/ui/tests/run.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../../.." && pwd)"
python3 "$HERE/../build.py" --test >/dev/null
SWF="$REPO/build/ui/soekul-test.swf"

RUFFLE="${RUFFLE:-}"
for c in "$RUFFLE" "$(command -v ruffle || true)" "$HOME/toyota-gavn-usb-package/ruffle"; do
  if [ -n "$c" ] && [ -x "$c" ]; then RUFFLE="$c"; break; fi
done
[ -x "$RUFFLE" ] || { echo "ruffle not found: set RUFFLE" >&2; exit 2; }

LOG="$REPO/build/ui/test.log"
RUST_LOG=warn,avm_trace=info timeout 120 "$RUFFLE" "$SWF" >"$LOG" 2>&1 &
PID=$!
for _ in $(seq 1 240); do
  grep -q "TESTS DONE" "$LOG" 2>/dev/null && break
  sleep 0.5
done
kill "$PID" 2>/dev/null || true
wait "$PID" 2>/dev/null || true

grep -oE "(PASS|FAIL) .*|TESTS DONE.*|[Ee]rror.*" "$LOG" | sed 's/\x1b\[[0-9;]*m//g' || true
grep -q "TESTS DONE pass=[0-9]* fail=0" "$LOG"
