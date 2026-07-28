#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo ":: Installing Sway Everforest Rice"

# Install packages
if command -v pacman &>/dev/null; then
    sudo pacman -S --noconfirm --needed \
        sway waybar wlogout rofi alacritty swaylock swayidle starship \
        grim slurp brightnessctl playerctl polkit-gnome swaybg \
        papirus-icon-theme ttf-jetbrains-mono-nerd stow
fi

# Remove existing configs to avoid stow conflicts
for dir in alacritty rofi sway swayidle swaylock waybar wlogout; do
    rm -rf "$HOME/.config/$dir"
done
rm -f "$HOME/.config/starship.toml"
rm -rf "$HOME/wallpapers"

# Stow everything into ~
cd "$DOTFILES_DIR"
stow -R --target="$HOME" .

echo ":: Done! Reload Sway with $mod+Shift+C"
