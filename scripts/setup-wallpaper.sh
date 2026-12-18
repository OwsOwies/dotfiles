#!/bin/sh
# One-time wallpaper setup (run after `stow i3`, and again when the monitor layout changes).
#
# Primary monitor -> wallpaper-main.jpg, other monitors -> wallpaper-cropped.jpg.
# If no monitor is marked primary (e.g. a laptop), the first one gets main.
#
# feh assigns images to monitors in order, so the list is built in monitor order.
# feh saves the command to ~/.fehbg, and i3 runs it on every login.

dir="$HOME/.config/i3"

files=$(xrandr --listactivemonitors | awk -v d="$dir" '
  NR>1 {kind[NR]="cropped"; if ($2 ~ /\*/) p=NR}
  END  {if (!p) p=2; kind[p]="main"
        for (i=2; i<=NR; i++) printf "%s/wallpaper-%s.jpg ", d, kind[i]}')

feh --bg-fill $files
