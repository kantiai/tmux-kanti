#!/usr/bin/env sh
# Reads the newest tmux buffer aloud, or stops when it already speaks.
NOTIFY="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)/kanti-notify"
"$NOTIFY" --stop 2>/dev/null && exit 0
TEXT="$(tmux show-buffer 2>/dev/null | head -c 4000)"
[ -n "$TEXT" ] || { tmux display-message "Kanti: copy some text first"; exit 0; }
PROBLEM="$("$NOTIFY" "$TEXT" 2>&1 >/dev/null)" || tmux display-message "Kanti could not speak: $PROBLEM"
