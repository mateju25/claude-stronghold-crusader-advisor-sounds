#!/usr/bin/env bash
# Rebuild plugin/sounds/ from a Stronghold Crusader install.
# Usage: ./extract.sh "/path/to/Stronghold Crusader Extreme"
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
game="${1:-$HOME/.local/share/Steam/steamapps/common/Stronghold Crusader Extreme}"
src="$game/fx/speech"
[ -d "$src" ] || { echo "not found: $src" >&2; exit 1; }
out="$here/plugin/sounds"
rm -rf "$out"
while read -r char cat file; do
  [[ -z "$char" || "$char" == \#* ]] && continue
  mkdir -p "$out/$char/$cat"
  # copied as-is (IMA ADPCM), ~4x smaller than PCM
  cp "$src/$file" "$out/$char/$cat/"
done < "$here/sounds.map"
echo "extracted $(find "$out" -name '*.wav' | wc -l) clips for $(ls "$out" | wc -l) characters into $out"
