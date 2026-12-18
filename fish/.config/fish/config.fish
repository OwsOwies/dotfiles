# CachyOS defaults (aliases, prompt, fastfetch greeting) – only if the package is installed
if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

# Disable the greeting (CachyOS runs fastfetch here)
function fish_greeting; end
