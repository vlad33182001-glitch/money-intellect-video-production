#!/usr/bin/env bash
set -euo pipefail
if [[ $# -lt 1 || $# -gt 2 ]]; then echo "Usage: $0 <input-video> [output.mp4]" >&2; exit 2; fi
command -v ffmpeg >/dev/null 2>&1 || { echo "ffmpeg not found. Install FFmpeg first." >&2; exit 127; }
input="$1"
[[ -f "$input" ]] || { echo "File not found: $input" >&2; exit 1; }
output="${2:-${input%.*}_vertical_1080x1920.mp4}"
[[ ! -e "$output" ]] || { echo "Refusing to overwrite: $output" >&2; exit 1; }
# Center crop to 9:16. Review framing manually before publishing.
ffmpeg -hide_banner -i "$input" -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30" -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -c:a aac -b:a 192k -ar 48000 -movflags +faststart "$output"
echo "Created: $output"
