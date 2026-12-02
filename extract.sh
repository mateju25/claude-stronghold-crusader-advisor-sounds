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
while read -r cat file; do
  [[ -z "$cat" || "$cat" == \#* ]] && continue
  mkdir -p "$out/$cat"
  # game files are IMA ADPCM; convert to plain PCM so any player handles them
  ffmpeg -nostdin -v error -y -i "$src/$file" -c:a pcm_s16le "$out/$cat/${file%.wav}.wav"
done < "$here/sounds.map"
echo "extracted $(find "$out" -name '*.wav' | wc -l) clips into $out"
