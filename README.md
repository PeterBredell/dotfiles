# dotfiles

Personal overrides for an Omarchy (Arch + Hyprland) laptop, managed with GNU stow.
Only files changed from Omarchy's defaults are tracked.

| Package | Files | What it does |
|---|---|---|
| `hypr` | `monitors.lua` | Laptop (eDP-1, 165 Hz) left, Samsung (HDMI-A-1, 143.98 Hz) right; workspaces 1–5 on the Samsung |
| `hypr` | `bindings.lua` | Unbinds keys for removed preinstalled apps |
| `hypr` | `bindings.lua` (Bible study) | SUPER+SHIFT+L opens or focuses the Blue Letter Bible web app |
| `webapps` | `Blue Letter Bible.desktop` + icon | Launcher for blueletterbible.org (lives in `~/.local/share`) |
| `mise` | `config.toml` | Global mise tools (claude, gh, node) |
| `mishkan` | `omarchy/themes/mishkan/` | "Mishkan" theme: Tabernacle palette (gold accent on #12141c), Hebrew wallpapers with SVG sources |
| `mishkan` | `omarchy/plugins/dog.workspaces/` | Workspace bar widget that colours the focused workspace with the theme accent |
| `bash` | `.bashrc` | `heb` function: shows Hebrew right-to-left via fribidi (`heb "שָׁלוֹם"` or `cmd \| heb`) |
| `foot` | `foot.ini` | Noto Serif Hebrew fallback font; grapheme shaping off (it drops Hebrew letters that carry niqqud) |

## Install

```sh
git clone https://github.com/PeterBredell/dotfiles.git ~/dotfiles
cd ~/dotfiles && stow --adopt -t ~ hypr mise mishkan foot bash webapps && git diff   # --adopt pulls in existing files; review then `git checkout .` to keep repo versions
```

After stowing, point the bar at the accent-coloured workspace widget and apply the theme:

```sh
sed -i 's/"omarchy.workspaces"/"dog.workspaces"/' ~/.config/omarchy/shell.json
omarchy theme set mishkan
```

foot has no bidi support, so Hebrew prints in logical (left-to-right) order. For correct right-to-left display, use `heb` from the `bash` package.

![Mishkan theme wallpaper](mishkan/.config/omarchy/themes/mishkan/preview.png)

## License

[MIT](LICENSE). The workspace widget is adapted from [Omarchy](https://github.com/basecamp/omarchy), MIT, copyright David Heinemeier Hansson. The Blue Letter Bible icon belongs to Blue Letter Bible and is not covered by the license.
