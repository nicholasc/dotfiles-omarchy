#!/usr/bin/env bash
# Install Claude Panel from this dotfiles fork (~/.config/claude-panel). Idempotent: safe to re-run.
# The app code lives here; Hyprland wiring is in ~/.config/hypr/claude-panel.lua.
set -euo pipefail

APP_DIR="$(cd "$(dirname "$(realpath "$0")")" && pwd)"
BIN_LINK="$HOME/.local/bin/claude-panel"
OLD_CHECKOUT="${XDG_DATA_HOME:-$HOME/.local/share}/claude-panel"

say() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[WARN]\033[0m %s\n' "$*" >&2; }
die() { printf '\033[1;31m[FAIL]\033[0m %s\n' "$*" >&2; exit 1; }

# 1. Packages (official repos only)
PKGS=(quickshell qmltermwidget python pipewire)
missing=()
for p in "${PKGS[@]}"; do pacman -Q "$p" >/dev/null 2>&1 || missing+=("$p"); done
if ((${#missing[@]})); then
  say "Installing: ${missing[*]}"
  sudo pacman -S --needed --noconfirm "${missing[@]}"
else
  say "Packages already installed"
fi
command -v claude >/dev/null 2>&1 || warn "claude CLI not on PATH (install it via mise before using the panel)"

# 2. Retire the old upstream checkout from earlier installs (its daemon is keyed to its own path)
if [ -x "$OLD_CHECKOUT/bin/claude-panel" ]; then
  say "Stopping and removing old checkout at $OLD_CHECKOUT"
  "$OLD_CHECKOUT/bin/claude-panel" stop >/dev/null 2>&1 || true
  if [ -d "$OLD_CHECKOUT/.git" ] && git -C "$OLD_CHECKOUT" diff --quiet HEAD --; then
    rm -rf "$OLD_CHECKOUT"
  else
    warn "$OLD_CHECKOUT has local changes; left in place"
  fi
fi

# 3. Executables + PATH link
chmod +x "$APP_DIR/bin/claude-panel" "$APP_DIR/scripts/launch.sh" "$APP_DIR/scripts/bridge.py"
mkdir -p "$(dirname "$BIN_LINK")"
ln -sfn "$APP_DIR/bin/claude-panel" "$BIN_LINK"
say "Linked $BIN_LINK -> $APP_DIR/bin/claude-panel"

# 4. Reload Hyprland + restart daemon when inside a session, then smoke check
if [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ] && command -v hyprctl >/dev/null 2>&1; then
  say "Reloading Hyprland"
  hyprctl reload >/dev/null
  "$BIN_LINK" restart
  "$BIN_LINK" status || die "Daemon not running; see ${XDG_RUNTIME_DIR:-/run/user/$UID}/claude-panel/panel.log"
else
  say "Not in a Hyprland session; daemon will start on next login"
fi

say "Done ($("$BIN_LINK" version)). Toggle with SUPER + SHIFT + C"
