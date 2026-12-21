# 🌸 CachyOS Dotfiles

My CachyOS + Hyprland desktop: near-black, pink (`#f28fb8`) and cream (`#fff6d6`).

| | |
|---|---|
| Window manager | Hyprland, configured in Lua (`hyprland.lua`) |
| Lock / idle / wallpaper | Hyprlock, Hypridle, Hyprpaper |
| Bar | Waybar |
| Launcher and menus | Rofi |
| Notifications / OSD | Mako, SwayOSD |
| Terminal | Kitty |
| Shell | Bash, ble.sh, Starship, zoxide, lsd, bat |
| Editors | Neovim (LazyVim), micro |
| File manager | Thunar |
| GTK theme | adw-gtk3-dark |
| Gaming overlay | MangoHud |

## Install

The repo mirrors `$HOME`. `install.sh` links each file into place and renames any file already there to `*.bak-<time>`.

```bash
git clone https://github.com/acoidaan/dotfiles.git ~/dotfiles
cd ~/dotfiles
paru -S --needed - < packages.txt
./install.sh
```

These need a manual step:

- **Wallpaper:** put an image at `~/Pictures/wallpaper.png` (used by Hyprpaper and Hyprlock).
- **[ble.sh](https://github.com/akinomyoga/ble.sh):** install to `~/.local/share/blesh`. Optional, `.bashrc` skips it if missing.
- **[nvm](https://github.com/nvm-sh/nvm):** install to `~/.nvm`. Optional, as above.
- **Keyboard sounds:** put wayvibes soundpacks in `~/.local/share/wayvibes/soundpacks` and choose the keyboard in wayvibes. Your user must be in the `input` group.

## Change for your machine

| What | Where |
|---|---|
| Monitors (`DP-1`, `DP-2`) | `.config/hypr/hyprland.lua`, `.config/hypr/hyprpaper.conf` |
| Keyboard layout (`es`) | `.config/hypr/hyprland.lua` |
| Audio devices | `.config/hypr/scripts/audio-*.sh` |
| CPU temperature sensor, NVIDIA GPU temperature | `.config/waybar/config.jsonc` |
| VPN connection name | `.local/bin/vpn`, `.local/bin/vpn-status` |
| MATLAB path | `.local/bin/matlab-hypr` |

## Keybindings

| Keys | Action |
|---|---|
| `Super` + `Enter` | Terminal |
| `Super` + `Space` | App launcher |
| `Super` + `E` | File manager |
| `Super` + `Q` | Close window |
| `Super` + `F` | Fullscreen |
| `Super` + arrows | Move focus |
| `Super` + `1`–`5` | Go to workspace |
| `Super` + `Shift` + `1`–`5` | Move window to workspace |
| `Super` + left / right mouse drag | Move / resize window |
| `Super` + `D` | Minimize window |
| `Super` + `S` | Show or hide minimized windows |
| `Super` + `V` | Clipboard history |
| `Super` + `.` | Toggle voice dictation (Handy) |
| `Super` + `K` | Toggle keyboard sounds |
| `Super` + `U` | Study launcher (`study`, not in this repo) |
| `Super` + `L` | Lock |
| `Super` + `Shift` + `P` | Power menu |
| `Super` + `Shift` + `M` | Exit Hyprland |
| `Print` | Capture an area, save and copy |
| `Shift` + `Print` | Capture the full screen, save and copy |

## Scripts

In `.local/bin`:

- `teclado-sonido`: turn keyboard sounds on or off.
- `probar-teclado`: try the soundpacks one by one and keep one.
- `vpn`, `vpn-status`: toggle and check the Proton VPN connection.
- `matlab-hypr`: run MATLAB with a no-dead-keys layout, restored on exit.

In `.config/hypr/scripts`: the power menu, the audio output switcher, and the Waybar audio and VPN indicators.
