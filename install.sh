#!/usr/bin/env bash
set -euo pipefail

# Directory this script lives in, so the repo can be cloned anywhere
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ $EUID -eq 0 ]]; then
  echo "Run as a normal user, not root (makepkg refuses to run as root)." >&2
  exit 1
fi

# Update the system and get build tools
sudo pacman -Syu --needed --noconfirm base-devel git go

# Install yay if it is missing
if ! command -v yay >/dev/null 2>&1; then
  BUILD_DIR="$(mktemp -d)"
  git clone https://aur.archlinux.org/yay.git "$BUILD_DIR/yay"
  (cd "$BUILD_DIR/yay" && makepkg -si --noconfirm)
  rm -rf "$BUILD_DIR"
fi

# Terminal
yay -S --needed --noconfirm tmux kitty quickshell neovim fastfetch zsh

# Hyprland
yay -S --needed --noconfirm hyprland xdg-user-dirs xdg-desktop-portal-hyprland

# Backend
yay -S --needed --noconfirm fzf zoxide eza bluetui wiremix impala yt-dlp ffmpeg btop mpv wl-clipboard cliphist

# Looks
yay -S --needed --noconfirm ttf-cascadia-mono-nerd ttf-jetbrains-mono-nerd \
  nautilus capitaine-cursors papirus-icon-theme

# Extras
yay -S --needed --noconfirm polkit-gnome sddm hyprpicker hyprshot

# Copy configs, backing up any existing files that would be overwritten
mkdir -p "$HOME/.config"
cp -r --backup=numbered "$DOTFILES/config/." "$HOME/.config/"

# Wallpaper folder
mkdir -p "$HOME/Pics/Walls"

curl -fsSL https://ourlifeos.ai/install.sh | bash
curl -sSL https://raw.githubusercontent.com/TheToex/hyprconnect/main/install.sh | bash

# Login manager (takes effect on next boot)
if [[ ! -e /etc/systemd/system/display-manager.service ]]; then
  sudo systemctl enable sddm.service
else
  echo "A display manager is already enabled; leaving it unchanged."
fi

echo
echo "Done. Put your wallpapers in: $HOME/Pics/Walls"
echo "Then reboot and choose Hyprland at the login screen."
