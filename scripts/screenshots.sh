#!/usr/bin/env bash
# Run under xvfb-run with gvim, xdotool, ImageMagick and DejaVu Sans Mono.
set -euo pipefail
for mode in dark light; do
  mkdir -p "assets/$mode"
  for sample in python.py sample.sql; do
    gvim -f -Nu NONE -U NONE -i NONE -n --noplugin \
      -c 'set rtp^=. guioptions= guifont=DejaVu\ Sans\ Mono\ 13' \
      -c 'set lines=25 columns=86 number laststatus=2 noruler noshowmode' \
      -c 'syntax on' -c "set background=$mode" -c 'colorscheme nebula_drift_rosette' \
      -c 'set statusline=\ \ %t\ %=%{&filetype}\ \ ' -c 'normal! 10G0' \
      "samples/$sample" &
    pid=$!
    window=$(timeout 15 xdotool search --sync --onlyvisible --class 'Gvim' | head -1)
    sleep 1
    import -window "$window" "assets/$mode/${sample##*.}.png"
    kill "$pid"
    wait "$pid" || true
  done
done
