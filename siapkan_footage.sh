#!/usr/bin/env bash
# Normalkan footage jadi 1080x1920, 30 fps konstan; ekstrak audio mentah dan frame sumber.
# Pakai:  siapkan_footage.sh <footage> <folder-kerja> [mulai-detik] [panjang-detik]
# Hasil:  kerja/footage_30.mp4, kerja/audio.wav (48 kHz stereo), kerja/frames_src/00000.png ...
# Footage landscape di-crop dari tengah (isi penuh layar), bukan digepengkan.
set -euo pipefail
if [ $# -lt 2 ]; then echo "Pakai: siapkan_footage.sh <footage> <folder-kerja> [mulai] [panjang]" >&2; exit 1; fi
IN="$1"; OUT="$2"; SS="${3:-0}"; T="${4:-}"
[ -f "$IN" ] || { echo "Footage $IN tidak ada." >&2; exit 1; }
mkdir -p "$OUT/frames_src"
TOPT=(); [ -n "$T" ] && TOPT=(-t "$T")
ffmpeg -y -hide_banner -loglevel error -ss "$SS" -i "$IN" "${TOPT[@]}" \
  -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30,setsar=1" \
  -r 30 -c:v libx264 -preset fast -crf 16 -pix_fmt yuv420p -c:a aac -ar 48000 "$OUT/footage_30.mp4"
ffmpeg -y -hide_banner -loglevel error -i "$OUT/footage_30.mp4" -vn -ar 48000 -ac 2 "$OUT/audio.wav"
ffmpeg -y -hide_banner -loglevel error -i "$OUT/footage_30.mp4" -start_number 0 "$OUT/frames_src/%05d.png"
N=$(find "$OUT/frames_src" -name '*.png' | wc -l | tr -d ' ')
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$OUT/footage_30.mp4")
echo "FOOTAGE_DUR=$D"
echo "FRAMES_SRC=$N"
