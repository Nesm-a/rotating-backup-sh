#!/usr/bin/env bash
# Tar a folder into DEST and keep only the newest KEEP archives.
set -euo pipefail
SRC=${1:?usage: backup.sh SRC DEST [KEEP]}
DEST=${2:?usage: backup.sh SRC DEST [KEEP]}
KEEP=${3:-5}
mkdir -p "$DEST"
name="$(basename "$SRC")-$(date +%Y%m%d-%H%M%S).tar.gz"
tar -czf "$DEST/$name" -C "$(dirname "$SRC")" "$(basename "$SRC")"
echo "created $DEST/$name"
ls -1t "$DEST"/"$(basename "$SRC")"-*.tar.gz | tail -n +"$((KEEP + 1))" | xargs -r rm --
