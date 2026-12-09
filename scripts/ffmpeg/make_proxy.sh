#!/usr/bin/env bash
set -euo pipefail
if [[ $# -lt 1 || $# -gt 2 ]]; then echo "Usage: $0 <input-video> [output-proxy.mp4]" >&2; exit 2; fi
command -v ffmpeg >/dev/null 2>&1 || { echo "ffmpeg not found. Install FFmpeg first." >&2; exit 127; }
input="$1"
[[ -f "$input" ]] || { echo "File not found: $input" >&2; exit 1; }
output="${2:-${input%.*}_proxy.mp4}"
[[ ! -e "$output" ]] || { echo "Refusing to overwrite: $output" >&2; exit 1; }
ffmpeg -hide_banner -i "$input" -map 0:v:0 -map 0:a? -vf "scale='min(960,iw)':-2:flags=lanczos" -c:v libx264 -preset veryfast -crf 28 -c:a aac -b:a 128k -movflags +faststart "$output"
echo "Created proxy: $output"
