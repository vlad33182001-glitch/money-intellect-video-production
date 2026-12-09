#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then echo "Usage: $0 <input-media-file>" >&2; exit 2; fi
command -v ffprobe >/dev/null 2>&1 || { echo "ffprobe not found. Install FFmpeg first." >&2; exit 127; }
input="$1"
[[ -f "$input" ]] || { echo "File not found: $input" >&2; exit 1; }
ffprobe -v error -show_entries format=filename,format_name,duration,size,bit_rate -show_entries stream=index,codec_type,codec_name,width,height,r_frame_rate,sample_rate,channels -of json "$input"
