# tmux colours for the current Omarchy theme. Rendered on theme switch;
# sourced by ~/.config/tmux/tmux.conf. Borders are blended 50% toward the
# background since tmux has no border opacity.
set -g @accent "{{ accent }}"
set -g @muted "{{ muted }}"
set -g pane-border-style "fg={{ mix color8 background 50% }}"
set -g pane-active-border-style "fg={{ mix accent background 50% }}"
set -g message-style "bg=default,fg={{ accent }}"
set -g message-command-style "bg=default,fg={{ accent }}"
set -g mode-style "bg={{ accent }},fg={{ background }}"
setw -g clock-mode-colour "{{ accent }}"
