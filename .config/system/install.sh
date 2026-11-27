#!/usr/bin/env bash
# Install packages and system files tracked in dotfiles: copies ~/.config/system/etc/** to /etc/**,
# then sets up the user services, theme-generated files and charbOS boot branding.
# Copies rather than symlinks, since /home may not be mounted when early services (udev) read them.
# Safe to re-run.
set -euo pipefail
src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/etc"

# Packages from the official repos.
#   nodejs:      runs ~/.local/bin/slack-theme and darkreader-theme (otherwise only a dependency of yt-dlp)
#   librsvg, imagemagick: render the charbOS logos in charbos-boot-theme
packages=(capitaine-cursors nodejs librsvg imagemagick)
sudo pacman -S --needed --noconfirm "${packages[@]}"

# Packages from the AUR.
aur_packages=(slack-desktop)
omarchy pkg aur add "${aur_packages[@]}"

# Cursor theme for GTK apps; Hyprland's own is set in ~/.config/hypr/looknfeel.lua.
gsettings set org.gnome.desktop.interface cursor-theme capitaine-cursors
echo "cursor theme set to capitaine-cursors"

cd "$src"
find . -type f -print0 | while IFS= read -r -d '' f; do
  sudo install -D -m 0644 -o root -g root "$f" "/etc/${f#./}"
  echo "installed /etc/${f#./}"
done

for group in input; do
  if id -nG "$USER" | grep -qw "$group"; then
    echo "$USER already in group $group"
  else
    sudo usermod -aG "$group" "$USER"
    echo "added $USER to group $group (log out and back in to apply)"
  fi
done

if [[ -d $src/modules-load.d ]]; then
  grep -hv -e '^#' -e '^[[:space:]]*$' "$src"/modules-load.d/*.conf | while read -r mod; do
    sudo modprobe "$mod" && echo "loaded module $mod"
  done
fi

if [[ -d $src/udev ]]; then
  sudo udevadm control --reload-rules
  sudo udevadm trigger
  echo "udev rules reloaded"
fi

# User services tracked in ~/.config/systemd/user (Slack theme injector).
systemctl --user daemon-reload
systemctl --user enable --now slack-theme.service
echo "slack-theme.service enabled"

# Apply the default theme (tracked in ~/.config/omarchy/themes/) so user templates
# (~/.config/omarchy/themed/*.tpl, e.g. slack.css) are rendered and the theme-set hooks run.
default_theme="retro-82-forest"
omarchy theme set "$default_theme" >/dev/null
echo "theme set: $(omarchy theme current)"

# Pick up user shell plugins (charbOS menu button) and the bar layout.
omarchy restart shell >/dev/null 2>&1 || true
echo "omarchy shell restarted"

# charbOS boot branding: Plymouth splash/unlock + Limine, in the current theme's colours.
"$HOME/.local/bin/charbos-boot-theme"

cat <<'EOF'

Manual steps left:
  - Open Slack from the launcher and log in (it uses ~/.local/share/slack-themed).
  - Dark Reader: Settings → Advanced → Export settings to ~/.config/omarchy/darkreader/base.json,
    run darkreader-theme, then import ~/Downloads/darkreader-omarchy.json.
EOF
