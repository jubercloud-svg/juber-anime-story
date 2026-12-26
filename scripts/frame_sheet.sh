#!/bin/sh
# Turns a video into pictures with 4 frames a second, so Claude can check it. A long or tall video gives several pages.
# Usage: sh frame_sheet.sh video.mp4 [out-name]
set -eu
[ -f "${1:-}" ] || { echo "usage: sh frame_sheet.sh video.mp4 [out-name]" >&2; exit 1; }
command -v ffmpeg >/dev/null || { echo "ffmpeg is not installed" >&2; exit 1; }
out="${2:-${1%.*}-sheet}"; out="${out%.jpg}"
w=$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 "$1" | tr -dc 0-9)
h=$(ffprobe -v error -select_streams v:0 -show_entries stream=height -of csv=p=0 "$1" | tr -dc 0-9)
if [ "$h" -gt "$w" ]; then tile=8x3; sw=220; n=24; else tile=6x6; sw=320; n=36; fi
rm -f "$out"-[0-9][0-9].jpg
ffmpeg -v error -y -i "$1" -vf "fps=4,scale=$sw:-2,tile=$tile:padding=4" -q:v 3 "$out-%02d.jpg"
ls "$out"-[0-9][0-9].jpg
echo "left to right, one frame every 0.25 s, $n frames on a page"
ffprobe -v error -select_streams a -show_entries stream=codec_name -of csv=p=0 "$1" | grep -q . && echo "sound: yes" || echo "sound: none"
