-- Claude Panel overlay. Installed by ~/.config/claude-panel/install.sh.

-- Replaces Omarchy's default SUPER + SHIFT + C (Calendar webapp).
o.rebind("SUPER + SHIFT + C", "Claude Panel", "claude-panel toggle")

-- Idle daemon so the first toggle is instant.
o.exec_on_start("claude-panel daemon")
