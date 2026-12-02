#!/usr/bin/env bash
# Play a random advisor line for a category. Usage: play.sh <category>
cat >/dev/null 2>&1 || true   # drain hook JSON on stdin
[ "${ADVISOR_SOUNDS:-on}" = "off" ] && exit 0

root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
shopt -s nullglob
clips=("$root/sounds/${1:-}"/*.wav)
[ ${#clips[@]} -eq 0 ] && exit 0
clip="${clips[RANDOM % ${#clips[@]}]}"
vol="${ADVISOR_VOLUME:-1.0}"

pidfile="${XDG_RUNTIME_DIR:-/tmp}/claude-advisor-sounds.pid"
if [ -f "$pidfile" ]; then
  pid="$(cat "$pidfile")"
  kill -- -"$pid" 2>/dev/null || kill "$pid" 2>/dev/null || true
fi

if command -v pw-play >/dev/null; then
  cmd=(pw-play --volume "$vol" "$clip")
elif command -v paplay >/dev/null; then
  cmd=(paplay "$clip")
elif command -v afplay >/dev/null; then
  cmd=(afplay -v "$vol" "$clip")
elif command -v aplay >/dev/null; then
  cmd=(aplay -q "$clip")
else
  exit 0
fi

setsid "${cmd[@]}" </dev/null >/dev/null 2>&1 &
echo $! >"$pidfile"
exit 0
