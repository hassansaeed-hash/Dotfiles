#!/usr/bin/env bash
set -euo pipefail

# Ensure base-devel and git are installed
sudo pacman -S --needed --noconfirm base-devel git go

# Create ~/.config if it does not exist and move into it
mkdir -p "$HOME/.config"
cd "$HOME/.config"

# Clone yay (skip cloning if the directory already exists)
git clone https://aur.archlinux.org/yay.git

# Build and install yay
cd "$HOME/.config/yay"
makepkg -si

# Install terminal
yay -S --noconfirm tmux kitty quickshell nvim fastfectch zsh

# Hyprland
yay -S --noconfirm hyprland xdg-user-dirs xdg-desktop-portal-hyprland

# Backend
yay -S --noconfirm fzf zoxide eza bluetui wiremix impala

# Looks
yay -S ttf-cascadia-mono-nerd ttf-jetbrains-mono-nerd
yay -S nautilus capitaine-cursors papirus-icon-theme

# Set Up
cp -r ~/Dotfiles/config/* ~/.config

# Borring
yay -S polkit-gnome sddm hyprpicker hyprshot
