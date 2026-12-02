# Hyprland + Quickshell Dotfiles

An Arch Linux desktop built on Hyprland, with a bar and popup windows written in Quickshell.

## Features

- Bottom bar: workspaces, clock, Bluetooth, network, volume and notifications
- Theme switcher: Everforest, Forest Night, Gruvbox, RosePine, Tokyo Night
- Prayer times window
- YouTube downloader window
- App launcher with search
- Notification popups

## Keybindings

| Keys            | Action             |
|-----------------|--------------------|
| `Super + ALT + Space`     | Theme switcher     |
| `Super + P`     | Prayer window      |
| `Super + Y`     | YouTube downloader |
| `Super + Space` | App launcher       |

In the theme switcher, press `1`-`9` to apply a theme, or `Enter` to apply the selected one.

## Install

Requires Arch Linux, an internet connection and a user with `sudo` access.

```bash
git clone https://github.com/hassansaeed-hash/Dotfiles.git ~/Dotfiles
cd ~/Dotfiles
bash install.sh
```

The script updates the system, installs `yay` and the packages, copies `config/` into `~/.config`
(existing files are kept as numbered backups), creates `~/Pics/Walls` and enables SDDM if no
display manager is enabled yet.

AUR packages are community-maintained. The script installs without prompts, so review it first.

## Wallpapers

Put your wallpapers in:

```
~/Pics/Walls
```

## Screenshots

Save your images in a `screenshots/` folder with these names.

| Desktop | Files |
|---|---|
| ![Desktop](screenshots/desktop.png) | ![Files](screenshots/files.png) |

| Theme switcher | Launcher |
|---|---|
| ![Themes](screenshots/switcher.png) | ![Launcher](screenshots/launcher.png) |

![Neovim and notifications](screenshots/neovim.png)
