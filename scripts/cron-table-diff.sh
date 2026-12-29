#!/bin/sh
set -eu
base="${CRON_BASELINE:-/etc/crontab.base}"
curr="$(mktemp)"
trap 'rm -f "$curr"' EXIT
crontab -l > "$curr" 2>/dev/null || true
added="$(diff -u "$base" "$curr" | grep -c '^+[^+]' || true)"
removed="$(diff -u "$base" "$curr" | grep -c '^-[^-]' || true)"
stdbuf -oL printf 'added=%s removed=%s\n' "$added" "$removed"