#!/usr/bin/env bash
# extract_posters.sh
# Extract first frame from each video as a JPEG poster for the `<video poster="...">` attribute.
# Usage: bash extract_posters.sh <video-dir>
# Example: bash extract_posters.sh ~/Desktop/my-bio-deck/video

set -euo pipefail

VIDEO_DIR="${1:-.}"

if ! command -v ffmpeg &>/dev/null; then
  echo "Error: ffmpeg is required but not installed."
  echo "Install it: brew install ffmpeg"
  exit 1
fi

for f in "$VIDEO_DIR"/*.mp4; do
  [ -f "$f" ] || continue
  base="$(basename "$f" .mp4)"
  out="$VIDEO_DIR/${base}.jpg"
  if [ -f "$out" ]; then
    echo "SKIP (exists): $out"
  else
    echo "EXTRACT: $f → $out"
    ffmpeg -y -i "$f" -vframes 1 -q:v 3 "$out" 2>/dev/null
  fi
done

echo "Done. Posters in: $VIDEO_DIR"
