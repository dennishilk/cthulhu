# Only auto-start at a local TTY1 login; SSH and nested shells are untouched.
if status is-login; and test (tty) = /dev/tty1; and not set -q DISPLAY; and not set -q WAYLAND_DISPLAY; and not set -q SSH_TTY
    exec start-hyprland
end
