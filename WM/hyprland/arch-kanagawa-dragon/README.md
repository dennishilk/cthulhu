# CTHULHU — Arch Linux + Hyprland · Kanagawa Dragon

25 December 2026 • Hyprland 0.57.2 (Lua) • Wayland

[English installation](INSTALL.en.md) · [Deutsche Installation](INSTALL.de.md)

A minimal daily workstation desktop rebuilt on the existing Arch installation, not a reinstall. The earlier NixOS/XMonad and Arch/dwm configurations are preserved as historical setups. This edition retains the Kanagawa Dragon palette, Kitty, Rofi, GTK and familiar keyboard shortcuts with independent 144 Hz and 60 Hz outputs.

## Real workstation results

- Ryzen 7 5800X3D, Radeon RX 9060 XT, 32 GiB RAM family (31.23 GiB reported).
- 3440×1440 at 144 Hz on DP-2; 1920×1080 at 60 Hz on HDMI-A-1.
- Native Vulkan War Thunder opened correctly in fullscreen; the old X11 workarounds were no longer needed for that test.
- WoW Forever in Lutris, OBS game capture and CurseForge worked in initial tests.
- Dwindle automatically tiled three Kitty windows after ignoring application maximize requests.
- Clipboard remained usable across monitors and a newly opened terminal after wl-clip-persist was started. No history database.
- The existing Radeon SCLK offset of −500 MHz was confirmed unchanged. No kernel changes are part of this desktop setup.

These are observations, not comparative FPS, frame-time or recording-quality benchmarks. The game tests preceded the final tiling and clipboard changes; retest your own applications.

## Files

The `home/` subtree is a portable configuration example reconstructed from the tested live session. It is not a byte-for-byte home backup; see [ATTRIBUTION.md](ATTRIBUTION.md). Copy only the files you want, and adapt connectors, wallpaper paths, fonts, applications and Fastfetch. This folder does not change the existing backup/restore framework.

- `home/.config/hypr/hyprland.lua` — monitor settings, appearance, familiar bindings, window rules, startup callbacks
- `home/.config/hypr/hyprpaper.conf` — two static wallpapers
- `home/.config/fish/conf.d/cthulhu-hyprland.fish` — optional TTY1 login startup
- `home/.config/kitty/`, `rofi/`, `gtk-3.0/`, `gtk-4.0/`, `fastfetch/` — theme templates

Blog: [English](https://www.dennishilk.com/blog/arch-hyprland-kanagawa-dragon/) · [Deutsch](https://www.dennishilk.com/de/blog/arch-hyprland-kanagawa-dragon/)
