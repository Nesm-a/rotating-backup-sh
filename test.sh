#!/usr/bin/env bash
set -e
tmp=$(mktemp -d)
mkdir "$tmp/data" && echo hi > "$tmp/data/a.txt"
for i in 1 2 3 4; do ./backup.sh "$tmp/data" "$tmp/out" 2 >/dev/null; sleep 1; done
n=$(ls "$tmp/out" | wc -l)
[ "$n" -eq 2 ] && echo "ok" || { echo "expected 2 archives, got $n"; exit 1; }
