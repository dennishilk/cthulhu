# Installation on Arch Linux

**Prerequisite:** working, fully updated Arch Linux. This guide targets Hyprland 0.57.2 with Lua, not older hyprland.conf releases. Existing applications, games, PipeWire and the kernel are left alone.

## 1. Packages

Kitty, Rofi, Thunar, Fish, Fastfetch, PipeWire, Steam, Lutris and OBS were already installed on the original system. Install the Wayland components:

```bash
sudo pacman -S --needed hyprland xdg-desktop-portal xdg-desktop-portal-gtk xdg-desktop-portal-hyprland xorg-xwayland grim slurp hyprpaper wl-clipboard wl-clip-persist
sudo pacman -S --needed sassc gnome-themes-extra breeze-icons
```

Install the existing applications individually if needed. The `google-chrome-stable` browser binding assumes it is installed; adjust it for your browser. `wpctl` belongs to the WirePlumber/PipeWire environment. Choose suitable fonts and your own image files for Rofi and Fastfetch. `gtk-engine-murrine` was unavailable on the test system and was not needed.

## 2. Configuration

Run the following examples in Bash from `WM/hyprland/arch-kanagawa-dragon`. Inspect existing files and back them up if needed. `cp -i` prompts before replacing existing destinations. Start with Hyprland files, then selectively apply the theme templates:

```bash
mkdir -p ~/.config/hypr
cp -i home/.config/hypr/hyprland.lua ~/.config/hypr/
cp -i home/.config/hypr/hyprpaper.conf ~/.config/hypr/
for component in kitty rofi gtk-3.0 gtk-4.0 fastfetch; do
    mkdir -p "$HOME/.config/$component"
    cp -i home/.config/"$component"/* "$HOME/.config/$component/"
done
```

Check connectors with `hyprctl monitors` from inside the session. Edit wallpaper paths in `hyprpaper.conf`; this repository intentionally contains no artwork. Fastfetch expects your own image at `~/.config/fastfetch/1.png`. For the optional age display, create your own marker with `touch ~/.config/fastfetch/cthulhu-born` if it does not exist.

## 3. GTK and icons

Install the pinned upstream theme as in the original session:

```bash
mkdir -p ~/.local/share
git clone https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme.git ~/.local/share/kanagawa-gtk-source
git -C ~/.local/share/kanagawa-gtk-source checkout --detach 55ca4ba249eba21f861b9866b71ab41bb8930318
bash ~/.local/share/kanagawa-gtk-source/themes/install.sh -n Kanagawa -t green -c dark --tweaks dragon
gsettings set org.gnome.desktop.interface gtk-theme 'Kanagawa-Green-Dark-Dragon'
gsettings set org.gnome.desktop.interface icon-theme 'breeze-dark'
```

GTK settings alone initially did not activate the theme in Thunar; the GSettings selection worked. A theme warning about `border-spacing` was observed, but the design worked. GTK4/libadwaita applications may have separate styling rules.

## 4. Test and start after TTY login

End the previous graphical session completely. Start manually from a local TTY:

```bash
start-hyprland
```

```bash
hyprctl monitors
hyprctl configerrors
hyprctl clients
```

Only after a successful test, copy the Fish autostart file. Disable any existing `startx` autostart to avoid launching two sessions. TTY2 remains a recovery route. Install the following only if Fish is the login shell:

```bash
mkdir -p ~/.config/fish/conf.d
cp -i home/.config/fish/conf.d/cthulhu-hyprland.fish ~/.config/fish/conf.d/
```

The live session first launched with a test file, then with the standard `hyprland.lua`. Old X11 components were removed only after testing. Do not remove all X11 packages wholesale: Steam and Lutris still required xorg-xrandr; XWayland stayed installed.

## 5. Controls and troubleshooting

| Key | Action |
|---|---|
| Super + Enter | Kitty |
| Super + B | Chrome |
| Super + D | Rofi |
| Super + T | Thunar |
| Super + O | OBS |
| Super + Q | Close window |
| Super + F | Toggle fullscreen |
| Super + Shift + F | Toggle floating |
| Super + Pfeile / arrows | Focus |
| Super + 1–0 | Workspace 1–10 |
| Super + Shift + 1–0 | Move window |
| Print | Region screenshot |
| Super + Shift + Escape | Exit session |

If a window hides others, inspect `hyprctl clients`. In our second Kitty window, `fullscreen: 1` (maximized, not true fullscreen) was the cause. Reset once with `hyprctl eval 'hl.dispatch(hl.dsp.window.fullscreen_state({internal = 0, client = 0, action = "set"}))'`. The supplied `suppress_event = "maximize"` rule then ignores client maximize requests, not true fullscreen requests. Test new windows; retest games.

The clipboard worked reliably from the browser to a newly opened Kitty instance after starting `wl-clip-persist --clipboard regular`. The configuration starts it at login, with no clipboard history. To test live if it is not already running:

```bash
hyprctl eval 'hl.exec_cmd("wl-clip-persist --clipboard regular")'
```

Apply config changes with `hyprctl reload`. Startup callbacks run when a session begins; reload alone does not run them again. If behavior changes unexpectedly, revert the relevant rule or startup entry. The guide contains no kernel or GPU tuning step.

[Hyprland 0.57 window rules](https://wiki.hypr.land/0.57.0/configuring/core/rules/window-rules/) · [Hyprpaper](https://github.com/hyprwm/hyprpaper) · [wl-clip-persist](https://github.com/Linus789/wl-clip-persist)
