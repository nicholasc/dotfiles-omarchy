#!/usr/bin/env bash
# Install packages and system files tracked in dotfiles: copies ~/.config/system/etc/** to /etc/**.
# Copies rather than symlinks, since /home may not be mounted when early services (udev) read them.
set -euo pipefail
src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/etc"

# Packages from the official repos.
packages=(capitaine-cursors)
sudo pacman -S --needed --noconfirm "${packages[@]}"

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
