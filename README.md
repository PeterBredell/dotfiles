# dotfiles

Personal overrides for an Omarchy (Arch + Hyprland) laptop, managed with GNU stow.
Only files changed from Omarchy's defaults are tracked.

| Package | Files | What it does |
|---|---|---|
| `hypr` | `monitors.lua` | Laptop (eDP-1, 165 Hz) left, Samsung (HDMI-A-1, 143.98 Hz) right; workspaces 1–5 on the Samsung |
| `hypr` | `bindings.lua` | Unbinds keys for removed preinstalled apps |
| `mise` | `config.toml` | Global mise tools (claude, gh, node) |

## Install

```sh
git clone https://github.com/PeterBredell/dotfiles.git ~/dotfiles
cd ~/dotfiles && stow --adopt -t ~ hypr mise && git diff   # --adopt pulls in existing files; review then `git checkout .` to keep repo versions
```
