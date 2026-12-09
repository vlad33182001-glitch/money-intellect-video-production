#!/usr/bin/env python3
"""Validate SRT numbering, timestamps and overlapping subtitle cues."""
from __future__ import annotations
import re
import sys
from pathlib import Path

TIME_RE = re.compile(r"^(\d{2}):(\d{2}):(\d{2}),(\d{3}) --> (\d{2}):(\d{2}):(\d{2}),(\d{3})$")

def to_ms(h: str, m: str, s: str, ms: str) -> int:
    return (((int(h) * 60 + int(m)) * 60) + int(s)) * 1000 + int(ms)

def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: python validate_srt.py <file.srt>", file=sys.stderr)
        return 2
    path = Path(sys.argv[1])
    if not path.is_file():
        print(f"File not found: {path}", file=sys.stderr)
        return 1
    blocks = re.split(r"\n\s*\n", path.read_text(encoding="utf-8-sig").strip())
    errors = 0
    previous_end = -1
    for cue_no, block in enumerate(blocks, start=1):
        lines = block.splitlines()
        if len(lines) < 3:
            print(f"ERROR cue {cue_no}: expected index, timestamp and subtitle text")
            errors += 1
            continue
        if not lines[0].strip().isdigit():
            print(f"ERROR cue {cue_no}: invalid cue number")
            errors += 1
        match = TIME_RE.match(lines[1].strip())
        if not match:
            print(f"ERROR cue {cue_no}: invalid timestamp: {lines[1]!r}")
            errors += 1
            continue
        values = match.groups()
        start, end = to_ms(*values[:4]), to_ms(*values[4:])
        if end <= start:
            print(f"ERROR cue {cue_no}: end must be after start")
            errors += 1
        if start < previous_end:
            print(f"WARNING cue {cue_no}: overlaps previous cue")
        if not any(line.strip() for line in lines[2:]):
            print(f"ERROR cue {cue_no}: empty subtitle text")
            errors += 1
        previous_end = max(previous_end, end)
    if errors:
        print(f"Validation finished: {errors} error(s).")
        return 1
    print(f"Validation passed: {len(blocks)} cue(s). Check warnings manually.")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
