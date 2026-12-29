#!/usr/bin/env bash
# Run in a dedicated Xvfb session with GVim, xdotool and ImageMagick.
set -euo pipefail
output=${1:-assets}
export GDK_BACKEND=x11 GDK_SCALE=1 GDK_DPI_SCALE=1
for mode in dark light; do
  mkdir -p "$output/$mode"
  for sample in python.py sample.sql observatory.lua observatory.ini; do
    for contrast in 0 1; do
      suffix=''
      if (( contrast )); then suffix=-hc; fi
      gvim -f -Nu NONE -U NONE -i NONE -n --noplugin \
        -c 'set rtp^=. guioptions= guifont=DejaVu\ Sans\ Mono\ 13' \
        -c 'set lines=25 columns=86 number laststatus=2 noruler noshowmode' \
        -c 'set guicursor=a:block-blinkon0' \
        -c 'syntax on' -c "set background=$mode" -c "let g:nebula_drift_rosette_high_contrast=$contrast" -c 'colorscheme nebula_drift_rosette' \
        -c 'set statusline=\ \ %t\ %=%{&filetype}\ \ ' -c 'normal! 10G0' \
        "samples/$sample" &
      pid=$!
      trap 'kill "$pid" 2>/dev/null || true' EXIT
      window=$(timeout 15 xdotool search --sync --onlyvisible --all --pid "$pid" --class 'Gvim')
      test -n "$window"
      sleep 1
      import -window "${window%%$'\n'*}" -strip "$output/$mode/${sample##*.}$suffix.png"
      kill "$pid"
      wait "$pid" || true
      trap - EXIT
    done
  done
done
