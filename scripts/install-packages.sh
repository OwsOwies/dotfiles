#!/bin/sh
# Installs the packages these dotfiles use (Arch Linux / CachyOS).
# Safe to re-run: packages that are already installed are skipped.
set -e

pacman_pkgs="
  git stow xorg-xrandr xclip
  i3-wm polybar rofi alacritty fish fisher tmux zed
  feh
  dunst picom redshift dex polkit-gnome
  flameshot gnome-calculator
  pamixer alsa-utils
  pacman-contrib
  ttf-hack-nerd
"
# feh             – wallpapers (scripts/setup-wallpaper.sh)
# dunst … polkit  – autostarted by i3
# flameshot, gnome-calculator – i3 keybindings
# pamixer, alsa-utils – volume keys in i3
# pacman-contrib  – checkupdates for the Polybar updates module
# ttf-hack-nerd   – font for Alacritty and Polybar icons

# From the AUR (on CachyOS some of these are in the official repos)
# xob          – volume bar (i3)
# i3lock-color – lock screen with blur (i3)
aur_pkgs="xob i3lock-color"

sudo pacman -S --needed $pacman_pkgs

if command -v paru >/dev/null 2>&1; then
  paru -S --needed $aur_pkgs
else
  echo "paru not found – install it from the AUR, then run:" >&2
  echo "  paru -S --needed $aur_pkgs" >&2
fi
