# dotfiles

My Linux desktop setup, synced between my PC and laptop with [GNU Stow](https://www.gnu.org/software/stow/).

![Desktop: i3 with Polybar, floating Alacritty with tmux and fastfetch](assets/screenshot.jpg)

## What's inside

| Package     | Tool                                                              | Config path            |
|-------------|-------------------------------------------------------------------|------------------------|
| `i3`        | [i3](https://i3wm.org/) window manager + wallpapers               | `~/.config/i3/`        |
| `polybar`   | [Polybar](https://github.com/polybar/polybar) status bar + scripts | `~/.config/polybar/`  |
| `rofi`      | [rofi](https://github.com/davatorium/rofi) launcher (gruvbox-dark) | `~/.config/rofi/`     |
| `alacritty` | [Alacritty](https://alacritty.org/) terminal                      | `~/.config/alacritty/` |
| `fish`      | [fish](https://fishshell.com/) shell                              | `~/.config/fish/`      |
| `tmux`      | [tmux](https://github.com/tmux/tmux) + TPM plugins                | `~/.config/tmux/`      |
| `zed`       | [Zed](https://zed.dev/) editor                                    | `~/.config/zed/`       |

Each of these directories is a Stow package that mirrors the layout of `$HOME`.
`scripts/` is **not** a Stow package – it holds one-time setup scripts.

## Installation

Arch Linux / CachyOS:

```sh
sudo pacman -S --needed git
git clone https://github.com/OwsOwies/dotfiles.git ~/dotfiles
cd ~/dotfiles
./scripts/install-packages.sh
stow i3 polybar rofi alacritty fish tmux zed
./scripts/setup.sh pc        # or: ./scripts/setup.sh laptop
```

`setup.sh` links the machine-specific files from the `machines/` folders, sets the wallpapers
and installs the fish ([fisher](https://github.com/jorgebucaran/fisher)) and tmux ([TPM](https://github.com/tmux-plugins/tpm)) plugins.
Plugin code is not stored in this repo, only the plugin lists.

Always list packages explicitly – `stow */` would also link the `scripts/` folder into `$HOME`.

Stow refuses to overwrite existing files. Move old configs out of the way first,
or use `stow --adopt` and review the result with `git diff`.

## Wallpapers

Wallpapers live in the `i3` package and are set with [feh](https://feh.finalrewind.org/):

- `wallpaper-main.jpg` – primary monitor (or the only one)
- `wallpaper-cropped.jpg` – secondary monitor (portrait)

`scripts/setup-wallpaper.sh` (called by `setup.sh`) detects the primary monitor with `xrandr`, sets the
wallpapers and lets feh save the command to `~/.fehbg`. i3 then runs `~/.fehbg`
on every login. Run the script again after changing the wallpapers or the
monitor layout.

Use sRGB images. Files with a different embedded color profile (e.g. Adobe RGB)
look washed out with feh – convert them first (needs `imagemagick` and `colord`):

```sh
magick input.jpg -intent perceptual -profile /usr/share/color/icc/colord/sRGB.icc -quality 95 wallpaper-main.jpg
```

## Updating

Configs in `~/.config` are symlinks into this repo, so edits land here directly:

```sh
cd ~/dotfiles
git add -p && git commit && git push   # on one machine
git pull                               # on the other
```
