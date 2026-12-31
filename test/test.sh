#!/bin/sh
# Both keys in the real tmux. A stand-in for the voice writes down what it was asked to say.
set -eu
P="$(CDPATH= cd -- "${1:-$(dirname -- "$0")/..}" && pwd)"; W="$(mktemp -d)"; T="tmux -L kt"
trap '$T kill-server 2>/dev/null || true; rm -rf "$W"' EXIT
mkdir "$W/bin"
for player in afplay paplay; do printf '#!/bin/sh\necho play >> "%s/played"; exec sleep 2\n' "$W" > "$W/bin/$player"; done
printf '#!/bin/sh\necho "$1" >> "%s/said"; exec "%s" "$@"\n' "$W" "$P/bin/$(uname -s | tr A-Z a-z)-$(uname -m)/kanti-tts" > "$W/voice"
chmod +x "$W/bin/"* "$W/voice"; : > "$W/said"
export PATH="$W/bin:$PATH" KANTI_BIN="$W/voice" KANTI_TMPDIR="$W"
$T -f /dev/null new-session -d -s api -n api -x 100 -y 30 "sh -i"
$T run-shell "$P/kanti.tmux"; $T list-keys -T prefix A; $T list-keys -T prefix K
key() { $T send-keys -t api "$@"; }
press() { $T run-shell -b -t api "$1"; }
announce="'$P/scripts/announce.sh' '$($T display -p -t api '#{pane_id}')'"; read="'$P/scripts/read.sh'"
press "$announce"; sleep 1; [ ! -s "$W/said" ]                       # nothing runs: nothing to wait for
key 'sleep 4' Enter; sleep 1; press "$announce"; sleep 6
cat "$W/said"; grep -Eqx 'sleep finished in [2-5] seconds, in window api\.' "$W/said"; sleep 2
: > "$W/said"; key 'sleep 4' Enter; sleep 1; press "$announce"; sleep 1; press "$announce"; sleep 5; [ ! -s "$W/said" ] # pressed twice
$T set-buffer "Your coffee is ready. It's hot, \"really\"; \$HOME."; press "$read"; sleep 1
grep -qx "Your coffee is ready. It's hot, \"really\"; \$HOME." "$W/said"
press "$read"; sleep 1; [ "$(wc -l < "$W/said")" -eq 1 ]                # pressed again: stopped, not read twice
[ ! -e "$W/kanti-notify-$(id -u).lock" ]
echo "tmux: PASS ($(tmux -V))"
