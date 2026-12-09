#!/usr/bin/env bash
set -euo pipefail
if [[ $# -lt 1 || $# -gt 2 ]]; then echo "Usage: $0 <input-video> [output.wav]" >&2; exit 2; fi
command -v ffmpeg >/dev/null 2>&1 || { echo "ffmpeg not found. Install FFmpeg first." >&2; exit 127; }
input="$1"
[[ -f "$input" ]] || { echo "File not found: $input" >&2; exit 1; }
output="${2:-${input%.*}_audio.wav}"
[[ ! -e "$output" ]] || { echo "Refusing to overwrite: $output" >&2; exit 1; }
ffmpeg -hide_banner -i "$input" -vn -ac 2 -ar 48000 -c:a pcm_s24le "$output"
echo "Created: $output"
