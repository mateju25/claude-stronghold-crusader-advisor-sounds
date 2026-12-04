#!/usr/bin/env bash
# Choose which character speaks. Usage: voice.sh [name]   (no name = list)
root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
state="${XDG_STATE_HOME:-$HOME/.local/state}/claude-advisor-sounds/character"
name="$(printf '%s' "${1:-}" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')"

chars=()
for d in "$root/sounds"/*/; do d="${d%/}"; chars+=("${d##*/}"); done
current="${ADVISOR_CHARACTER:-}"
[ -z "$current" ] && [ -f "$state" ] && current="$(head -n1 "$state")"
current="${current:-advisor}"

if [ -z "$name" ]; then
  echo "Current voice: $current"
  echo "Available: ${chars[*]} random"
  exit 0
fi

if [ "$name" != random ] && [ ! -d "$root/sounds/$name" ]; then
  echo "Unknown character '$name'. Available: ${chars[*]} random" >&2
  exit 1
fi

mkdir -p "$(dirname "$state")" && printf '%s\n' "$name" >"$state" || {
  echo "Could not write $state" >&2
  exit 1
}
echo "Voice set to $name."
[ -n "${ADVISOR_CHARACTER:-}" ] && echo "Note: ADVISOR_CHARACTER=$ADVISOR_CHARACTER is set and overrides this."

# preview: greet in the new voice
if [ "$name" != random ]; then
  echo '{}' | ADVISOR_CHARACTER="$name" "$root/scripts/play.sh" start
fi
exit 0
