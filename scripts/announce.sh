#!/usr/bin/env sh
# Waits for the command in a pane to end and says so. Pressed again, it forgets.
PANE="$1"
NOTIFY="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)/kanti-notify"
get() { tmux display-message -p -t "$PANE" "$1" 2>/dev/null; }
NAME="$(get '#{pane_current_command}')"
SHELL_NAME="$(get '#{b:default-shell}')"
if [ "$(tmux show-option -pqv -t "$PANE" @kanti-announce)" = on ]; then
  tmux set-option -pu -t "$PANE" @kanti-announce
  tmux display-message "Kanti will not say it"
  exit 0
fi
case "$NAME" in
  "$SHELL_NAME"|bash|zsh|fish|sh|dash|ksh) tmux display-message "Kanti: nothing is running in this pane"; exit 0 ;;
esac
tmux set-option -p -t "$PANE" @kanti-announce on
tmux display-message "Kanti will say when $NAME is done"
START="$(date +%s)"
while [ "$(tmux show-option -pqv -t "$PANE" @kanti-announce 2>/dev/null)" = on ]; do
  NOW="$(get '#{pane_current_command}')"
  if [ -z "$NOW" ] || [ "$NOW" != "$NAME" ]; then
    WINDOW="$(get '#{window_name}')"
    tmux set-option -pu -t "$PANE" @kanti-announce 2>/dev/null
    TIME="$("$NOTIFY" --dry-run --cmd "$NAME" --status 0 --duration $(($(date +%s) - START)))"
    [ -z "$WINDOW" ] || [ "$WINDOW" = "$NOW" ] || TIME="${TIME%.}, in window $WINDOW."
    exec "$NOTIFY" "$TIME"
  fi
  sleep 1
done
