#!/usr/bin/env bash
# Satukan frame hasil edit + audio asli footage jadi MP4 (H.264 + AAC, 30 fps, tepat DUR x 30 frame).
# Pakai:  ekspor_th.sh <folder-frames> <audio-asli.wav> <output.mp4> <DUR> [musik|-] [volume-musik=0.15]
# Audio dipotong/di-pad ke DUR, fade-out 0,3 detik. Musik opsional di-duck saat user bicara.
set -euo pipefail
if [ $# -lt 4 ]; then echo "Pakai: ekspor_th.sh <frames> <audio> <out.mp4> <DUR> [musik|-] [vol]" >&2; exit 1; fi
FR="$1"; AU="$2"; OUT="$3"; DUR="$4"; MU="${5:--}"; VOL="${6:-0.15}"
FRAMES=$((DUR*30))
ADA=$(find "$FR" -maxdepth 1 -name '[0-9][0-9][0-9][0-9][0-9].png' | wc -l | tr -d ' ')
[ "$ADA" -eq "$FRAMES" ] || { echo "Jumlah frame $ADA, seharusnya $FRAMES ($DUR detik x 30). Render dulu yang kurang." >&2; exit 2; }
FMT="aresample=48000,aformat=sample_fmts=fltp:channel_layouts=stereo"
END=$(awk -v d="$DUR" 'BEGIN{print d-0.3}')
IN=(-framerate 30 -i "$FR/%05d.png" -i "$AU")
if [ "$MU" != "-" ]; then
  IN+=(-stream_loop -1 -i "$MU")
  if ffmpeg -hide_banner -h filter=amix 2>/dev/null | grep -q normalize; then MIX="amix=inputs=2:duration=longest:normalize=0"; else MIX="amix=inputs=2:duration=longest,volume=2"; fi
  FG="[1:a]$FMT,apad=whole_dur=$DUR,atrim=0:$DUR,asetpts=PTS-STARTPTS,asplit=2[v1][v2];\
[2:a]$FMT,atrim=0:$DUR,asetpts=PTS-STARTPTS,volume=$VOL,afade=t=out:st=$(awk -v d="$DUR" 'BEGIN{print d-1.5}'):d=1.5[bg];\
[bg][v1]sidechaincompress=threshold=0.03:ratio=8:attack=20:release=300[duck];\
[duck][v2]$MIX,afade=t=out:st=$END:d=0.3,alimiter=limit=0.95[aout]"
else
  FG="[1:a]$FMT,apad=whole_dur=$DUR,atrim=0:$DUR,asetpts=PTS-STARTPTS,afade=t=out:st=$END:d=0.3,alimiter=limit=0.95[aout]"
fi
ffmpeg -y -hide_banner -loglevel error "${IN[@]}" -filter_complex "$FG" -map 0:v -map "[aout]" \
  -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p -r 30 -frames:v "$FRAMES" \
  -c:a aac -b:a 192k -ar 48000 -t "$DUR" -movflags +faststart "$OUT"
echo "Selesai: $OUT ($DUR detik, $FRAMES frame). Lanjut cek dengan cek.sh."
