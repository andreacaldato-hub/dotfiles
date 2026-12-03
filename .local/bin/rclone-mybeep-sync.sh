#!/usr/bin/env bash
# Mirror MyBeep course files to Google Drive as:
#   <corso di laurea>/Anno <n>/<corso>/...
# Local layout under ~/MyBeep/data is left untouched.
set -euo pipefail

DATA_DIR="${MYBEEP_DATA_DIR:-$HOME/MyBeep/data}"
REMOTE="${MYBEEP_REMOTE:-gdrive:MyBeep}"
RCLONE="${RCLONE_BIN:-$HOME/.local/bin/rclone}"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}"
LOG="${MYBEEP_LOG:-$STATE_DIR/rclone-mybeep-sync.log}"
LOCK="$STATE_DIR/rclone-mybeep-sync.lock"
MAP="$(mktemp)"
trap 'rm -f "$MAP"' EXIT

mkdir -p "$STATE_DIR"

# Ruota il log se supera 5 MB.
if [ -f "$LOG" ] && [ "$(stat -c %s "$LOG" 2>/dev/null || echo 0)" -gt 5242880 ]; then
    mv -f "$LOG" "$LOG.1"
fi

# Un solo sync alla volta (upload iniziale e timer condividono lo stesso lock).
exec 9>"$LOCK"
if ! flock -n 9; then
    echo "[$(date -Is)] sync già in corso, salto" >>"$LOG"
    exit 0
fi

exec >>"$LOG" 2>&1
echo "[$(date -Is)] avvio sync MyBeep -> $REMOTE"

python3 - "$DATA_DIR" <<'PY' >"$MAP"
import json
import sys
from pathlib import Path

data = Path(sys.argv[1])
for course_dir in sorted(data.glob("Anno_*/*")):
    if not course_dir.is_dir():
        continue
    info_file = course_dir / "course_info.json"
    if info_file.exists():
        info = json.loads(info_file.read_text(encoding="utf-8"))
        degree = (info.get("degree") or "Ingegneria Fisica").strip()
        year = info.get("year_index")
    else:
        degree = "Ingegneria Fisica"
        year = None
        print(f"ATTENZIONE: {course_dir} senza course_info.json, uso {degree}", file=sys.stderr)
    if year is None:
        year = int(course_dir.parent.name.split("_", 1)[1])
    dest = f"{degree}/Anno {year}/{course_dir.name}"
    print(f"{course_dir}\t{dest}")
PY

count=0
while IFS=$'\t' read -r src rel; do
    count=$((count + 1))
    echo "[$(date -Is)] ($count) $rel"
    "$RCLONE" copy "$src" "$REMOTE/$rel" \
        --create-empty-src-dirs \
        --fast-list \
        --transfers 4 --checkers 8 \
        --tpslimit 8 --tpslimit-burst 10 \
        --drive-chunk-size 64M \
        --retries 5 --low-level-retries 20 \
        --log-level INFO --stats 10s --stats-one-line
done <"$MAP"

echo "[$(date -Is)] sync completata"
