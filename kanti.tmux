#!/usr/bin/env sh
# tmux plugin. In ~/.tmux.conf: set -g @plugin 'kantiai/tmux-kanti'
DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
option() { v="$(tmux show-option -gqv "$1")"; printf '%s' "${v:-$2}"; }

# prefix + A: say when the command in this pane is done. Again: forget it.
tmux bind-key "$(option @kanti-announce-key A)" run-shell -b "'$DIR/scripts/announce.sh' '#{pane_id}'"
# prefix + K: read the last copied text aloud. Again: stop.
tmux bind-key "$(option @kanti-read-key K)" run-shell -b "'$DIR/scripts/read.sh'"
