-- User override of $OMARCHY_PATH/default/themed/hyprland.lua.tpl
-- Active border: the theme's accent, darkened 35% toward the theme's own background.
local active_border_color = "{{ mix accent background 35% }}"
local inactive_border_color = {{ hypr_gradient hyprland_inactive_border rgba(595959aa) }}

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})
