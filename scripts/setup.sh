#!/bin/sh
# Per-machine setup. Run once on each machine after `stow`:
#   ./scripts/setup.sh pc
#   ./scripts/setup.sh laptop
#
# - points machine.* symlinks to the matching files in machines/
#   (git-ignored, so the working tree stays clean on both machines)
# - sets the wallpapers
# - installs fish and tmux plugins (skips what is already installed)
#
# Safe to re-run.
set -e

machine="$1"
case "$machine" in
  pc|laptop) ;;
  *) echo "Usage: $0 pc|laptop" >&2; exit 1 ;;
esac

repo="$(cd "$(dirname "$0")/.." && pwd)"

# link <config dir in repo> <extension>
link() {
  target="machines/$machine.$2"
  if [ ! -f "$repo/$1/$target" ]; then
    echo "Missing $1/$target" >&2; exit 1
  fi
  ln -sfn "$target" "$repo/$1/machine.$2"
  echo "$1/machine.$2 -> $target"
}

link alacritty/.config/alacritty toml
link polybar/.config/polybar ini
link i3/.config/i3 conf

"$repo/scripts/setup-wallpaper.sh"

# fish plugins (listed in fish_plugins)
fish -c 'fisher update'

# tmux plugins (listed in tmux.conf)
tpm="$HOME/.config/tmux/plugins/tpm"
[ -d "$tpm" ] || git clone https://github.com/tmux-plugins/tpm "$tpm"
"$tpm/bin/install_plugins"

echo "Done. Reload i3 (\$mod+Shift+c) to apply."
