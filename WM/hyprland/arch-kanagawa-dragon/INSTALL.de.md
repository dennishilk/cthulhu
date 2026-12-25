# Installation auf Arch Linux

**Voraussetzung:** funktionierendes, vollständig aktualisiertes Arch Linux. Diese Anleitung richtet sich an Hyprland 0.57.2 mit Lua, nicht ältere hyprland.conf-Versionen. Die bestehenden Anwendungen, Spiele, PipeWire und der Kernel bleiben unangetastet.

## 1. Pakete

Auf dem bestehenden System waren Kitty, Rofi, Thunar, Fish, Fastfetch, PipeWire, Steam, Lutris und OBS bereits vorhanden. Installiert wurden die Wayland-Komponenten:

```bash
sudo pacman -S --needed hyprland xdg-desktop-portal xdg-desktop-portal-gtk xdg-desktop-portal-hyprland xorg-xwayland grim slurp hyprpaper wl-clipboard wl-clip-persist
sudo pacman -S --needed sassc gnome-themes-extra breeze-icons
```

Bei Bedarf installiere die oben genannten Anwendungen einzeln. Der Browser-Bind `google-chrome-stable` setzt den entsprechenden installierten Browser voraus; passe ihn an. `wpctl` gehört zur WirePlumber/PipeWire-Umgebung. Für Rofi und Fastfetch passende Schriftarten und eigene Bilddateien wählen. `gtk-engine-murrine` war auf dem Testsystem nicht verfügbar und wurde nicht benötigt.

## 2. Konfiguration übernehmen

Im Verzeichnis `WM/hyprland/arch-kanagawa-dragon` ausführen. Die folgenden Beispiele sind bewusst Bash-kompatibel. Vorhandene Dateien prüfen und bei Bedarf sichern. `cp -i` fragt bei vorhandenen Zielen nach. Erst die Hyprland-Dateien, dann bei Bedarf die Theme-Vorlagen:

```bash
mkdir -p ~/.config/hypr
cp -i home/.config/hypr/hyprland.lua ~/.config/hypr/
cp -i home/.config/hypr/hyprpaper.conf ~/.config/hypr/
for component in kitty rofi gtk-3.0 gtk-4.0 fastfetch; do
    mkdir -p "$HOME/.config/$component"
    cp -i home/.config/"$component"/* "$HOME/.config/$component/"
done
```

Monitornamen mit `hyprctl monitors` innerhalb der Sitzung prüfen. Wallpaper-Pfade in `hyprpaper.conf` ändern; das Repository enthält absichtlich keine Bilder. Fastfetch erwartet für das Bild `~/.config/fastfetch/1.png`. Für die optionale Altersanzeige einen eigenen Marker mit `touch ~/.config/fastfetch/cthulhu-born` erzeugen, falls noch nicht vorhanden.

## 3. GTK und Icons

Theme-Installation mit dem festgelegten Upstream-Stand, wie im Originalversuch:

```bash
mkdir -p ~/.local/share
git clone https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme.git ~/.local/share/kanagawa-gtk-source
git -C ~/.local/share/kanagawa-gtk-source checkout --detach 55ca4ba249eba21f861b9866b71ab41bb8930318
bash ~/.local/share/kanagawa-gtk-source/themes/install.sh -n Kanagawa -t green -c dark --tweaks dragon
gsettings set org.gnome.desktop.interface gtk-theme 'Kanagawa-Green-Dark-Dragon'
gsettings set org.gnome.desktop.interface icon-theme 'breeze-dark'
```

Die GTK-Settings allein reichten im Live-Test für Thunar zunächst nicht aus; die GSettings-Auswahl wirkte. Die Warnung zu `border-spacing` im Theme wurde beobachtet, das Design funktionierte. GTK4/libadwaita-Anwendungen können eigene Styling-Regeln haben.

## 4. Test und Start nach TTY-Login

Zuerst die bisherige grafische Sitzung vollständig beenden. Am lokalen TTY manuell starten:

```bash
start-hyprland
```

```bash
hyprctl monitors
hyprctl configerrors
hyprctl clients
```

Erst nach erfolgreichem Test die Fish-Autostart-Datei übernehmen. Einen eventuell vorhandenen `startx`-Autostart deaktivieren, damit nicht zwei Sitzungen starten. TTY2 bleibt ein Rettungsweg. Die folgenden Dateien nur installieren, wenn Fish die Login-Shell ist:

```bash
mkdir -p ~/.config/fish/conf.d
cp -i home/.config/fish/conf.d/cthulhu-hyprland.fish ~/.config/fish/conf.d/
```

Die Live-Sitzung startete zunächst mit einer Testdatei, danach mit der Standarddatei `hyprland.lua`. Alte X11-Komponenten wurden erst nach dem Test entfernt. Nicht pauschal X11-Pakete löschen: Steam und Lutris brauchten weiterhin xorg-xrandr; XWayland blieb installiert.

## 5. Bedienung und Fehlersuche

| Key | Aktion |
|---|---|
| Super + Enter | Kitty |
| Super + B | Chrome |
| Super + D | Rofi |
| Super + T | Thunar |
| Super + O | OBS |
| Super + Q | Fenster schließen |
| Super + F | Vollbild umschalten |
| Super + Shift + F | Floating umschalten |
| Super + Pfeile / arrows | Fokus |
| Super + 1–0 | Workspace 1–10 |
| Super + Shift + 1–0 | Fenster verschieben |
| Print | Bereichs-Screenshot |
| Super + Shift + Escape | Sitzung beenden |

Wenn ein Fenster andere verdeckt, zeigt `hyprctl clients` den Grund. Bei unserem zweiten Kitty war `fullscreen: 1` (maximiert, nicht echtes Vollbild) der Auslöser. Einmalig per `hyprctl eval 'hl.dispatch(hl.dsp.window.fullscreen_state({internal = 0, client = 0, action = "set"}))'` zurücksetzen. Die mitgelieferte Regel `suppress_event = "maximize"` ignoriert danach Anwendungsanfragen zum Maximieren, nicht echte Vollbildanfragen. Neue Fenster testen. Spiele erneut prüfen.

Die Zwischenablage funktionierte erst zuverlässig beim Wechsel vom Browser zu einer neu geöffneten Kitty-Instanz, nachdem `wl-clip-persist --clipboard regular` lief. Die Datei startet es einmal beim Login. Kein Clipboard-Verlauf. Für einen Live-Test, sofern noch keine Instanz läuft:

```bash
hyprctl eval 'hl.exec_cmd("wl-clip-persist --clipboard regular")'
```

Konfigurationsänderungen mit `hyprctl reload` laden. Autostart-Callbacks laufen beim Sitzungsstart; Reload alleine startet sie nicht erneut. Bei unerwünschtem Verhalten Regel oder Autostart-Eintrag zurücknehmen. Diese Anleitung enthält keinen Kernel- oder GPU-Tuning-Schritt.

[Hyprland 0.57 window rules](https://wiki.hypr.land/0.57.0/configuring/core/rules/window-rules/) · [Hyprpaper](https://github.com/hyprwm/hyprpaper) · [wl-clip-persist](https://github.com/Linus789/wl-clip-persist)
