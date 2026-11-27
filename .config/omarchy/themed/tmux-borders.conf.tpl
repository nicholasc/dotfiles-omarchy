# Pane borders blended 50% toward the background (tmux has no border opacity).
# Rendered on theme switch; sourced by ~/.config/tmux/tmux.conf.
set -g pane-border-style "fg={{ mix color8 background 50% }}"
set -g pane-active-border-style "fg={{ mix blue background 50% }}"
