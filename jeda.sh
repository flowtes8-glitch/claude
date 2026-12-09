#!/usr/bin/env bash
# Cari jeda (hening) di audio, lalu cetak potongan "bicara" dengan waktu mulai-selesai.
# Pakai:  jeda.sh <audio> [noise-dB=-35] [jeda-min-detik=0.35]
# Ini dasar memotong per kalimat dan membuang napas panjang. Waktu hanya perkiraan dari volume.
set -euo pipefail
if [ $# -lt 1 ]; then echo "Pakai: jeda.sh <audio> [noise] [jeda-min]" >&2; exit 1; fi
A="$1"; N="${2:--35}"; D="${3:-0.35}"
TOT=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$A")
ffmpeg -hide_banner -i "$A" -af "silencedetect=noise=${N}dB:d=${D}" -vn -f null - 2>&1 \
 | grep -oE 'silence_(start|end): [0-9.]+' | awk -v tot="$TOT" '
  /silence_start/ {ss[++n]=$2}
  /silence_end/   {se[++m]=$2}
  END {
    prev=0; k=0
    for (i=1;i<=n;i++) { if (ss[i]-prev>0.15) { k++; printf "%d\t%.2f\t%.2f\t(%.2f dtk)\n", k, prev, ss[i], ss[i]-prev }
                         prev=(i<=m)?se[i]:tot }
    if (tot-prev>0.15) { k++; printf "%d\t%.2f\t%.2f\t(%.2f dtk)\n", k, prev, tot, tot-prev }
  }' | sed '1i no\tmulai\tselesai\tpanjang'
