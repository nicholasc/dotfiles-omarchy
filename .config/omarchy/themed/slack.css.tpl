/* Omarchy theme for Slack, injected over DevTools by slack-theme (see ~/.local/bin/slack-theme). */

html, body, body[class*="sk-client-theme"] {
  /* Surfaces */
  --dt_color-base-pry: {{ background }} !important;
  --dt_color-base-sec: {{ background }} !important;
  --dt_color-base-ter: {{ lighter_background }} !important;
  --dt_color-base-inv-pry: {{ lighter_background }} !important;
  --dt_color-base-modal: {{ darker_background }}99 !important;
  --dt_color-base-pry-hover: {{ foreground }}14 !important;
  --dt_color-base-pry-pressed: {{ foreground }}2e !important;
  --dt_color-base-sec-hover: {{ foreground }}14 !important;
  --dt_color-base-sec-pressed: {{ foreground }}2e !important;
  --dt_color-base-ter-hover: {{ foreground }}14 !important;
  --dt_color-base-ter-pressed: {{ foreground }}2e !important;
  --dt_color-ctr-pry: {{ lighter_background }} !important;
  --dt_color-ctr-sec: {{ lighter_background }} !important;
  --dt_color-ctr-pry-hover: {{ foreground }}14 !important;
  --dt_color-ctr-pry-pressed: {{ foreground }}2e !important;
  --dt_color-ctr-sec-hover: {{ foreground }}14 !important;
  --dt_color-ctr-sec-pressed: {{ foreground }}2e !important;
  --dt_color-surf-pry: {{ foreground }}0f !important;
  --dt_color-surf-pry-hover: {{ foreground }}14 !important;
  --dt_color-surf-pry-pressed: {{ foreground }}2e !important;
  --dt_color-surf-sec: {{ foreground }}40 !important;
  --dt_color-surf-inv: {{ foreground }}2e !important;

  /* Highlight surfaces (info, success, warning, important) */
  --dt_color-base-hgl-1: {{ mix background blue 20% }} !important;
  --dt_color-base-hgl-2: {{ mix background green 20% }} !important;
  --dt_color-base-hgl-3: {{ mix background yellow 20% }} !important;
  --dt_color-base-imp: {{ mix background red 20% }} !important;
  --dt_color-base-inv-hgl-1: {{ blue }} !important;
  --dt_color-base-inv-hgl-2: {{ green }} !important;
  --dt_color-base-inv-hgl-3: {{ yellow }} !important;
  --dt_color-base-inv-imp: {{ red }} !important;
  --dt_color-surf-hgl-1: {{ blue }}40 !important;
  --dt_color-surf-hgl-2: {{ green }}40 !important;
  --dt_color-surf-hgl-3: {{ yellow }}2e !important;
  --dt_color-surf-imp: {{ red }}40 !important;

  /* Text */
  --dt_color-content-pry: {{ foreground }} !important;
  --dt_color-content-sec: {{ light_foreground }} !important;
  --dt_color-content-ter: {{ dark_foreground }} !important;
  --dt_color-content-inv-pry: {{ foreground }} !important;
  --dt_color-content-inv-sec: {{ light_foreground }} !important;
  --dt_color-content-hgl-1: {{ blue }} !important;
  --dt_color-content-hgl-2: {{ green }} !important;
  --dt_color-content-hgl-3: {{ yellow }} !important;
  --dt_color-content-imp: {{ red }} !important;
  --dt_color-content-inv-hgl-1: {{ blue }} !important;
  --dt_color-content-inv-hgl-2: {{ green }} !important;
  --dt_color-content-inv-hgl-3: {{ yellow }} !important;
  --dt_color-content-inv-imp: {{ red }} !important;

  /* Outlines */
  --dt_color-otl-pry: {{ muted }} !important;
  --dt_color-otl-sec: {{ muted }}80 !important;
  --dt_color-otl-ter: {{ muted }}4d !important;
  --dt_color-otl-inv-pry: {{ muted }} !important;
  --dt_color-otl-inv-sec: {{ muted }}80 !important;
  --dt_color-otl-inv-ter: {{ muted }}4d !important;
  --dt_color-otl-hgl-1: {{ blue }} !important;
  --dt_color-otl-hgl-2: {{ green }} !important;
  --dt_color-otl-hgl-3: {{ yellow }} !important;
  --dt_color-otl-imp: {{ red }} !important;

  /* Window chrome and sidebar (Slack's workspace theme) */
  --dt_color-theme-base-pry: {{ dark_background }} !important;
  --dt_color-theme-base-sec: {{ darker_background }} !important;
  --dt_color-theme-base-inv-pry: {{ dark_background }} !important;
  --dt_color-theme-base-inv-sec: {{ darker_background }} !important;
  --dt_color-theme-base-hgl-1: {{ accent }} !important;
  --dt_color-theme-base-inv-hgl-1: {{ accent }} !important;
  --dt_color-theme-base-hgl-2: {{ green }} !important;
  --dt_color-theme-base-inv-hgl-2: {{ green }} !important;
  --dt_color-theme-base-imp: {{ red }} !important;
  --dt_color-theme-base-inv-imp: {{ red }} !important;
  --dt_color-theme-content-pry: {{ foreground }} !important;
  --dt_color-theme-content-sec: {{ light_foreground }} !important;
  --dt_color-theme-content-ter: {{ background }} !important;
  --dt_color-theme-content-hgl-1: {{ background }} !important;
  --dt_color-theme-content-imp: {{ background }} !important;
  --dt_color-theme-content-inv-pry: {{ foreground }} !important;
  --dt_color-theme-content-inv-sec: {{ light_foreground }} !important;
  --dt_color-theme-content-inv-ter: {{ dark_foreground }} !important;
  --dt_color-theme-content-inv-imp: {{ background }} !important;
  --dt_color-theme-surf-pry: {{ foreground }}40 !important;
  --dt_color-theme-surf-sec: {{ accent }}4d !important;
  --dt_color-theme-surf-ter: {{ darker_background }}bf !important;
  --dt_color-theme-surf-inv-pry: {{ foreground }}40 !important;
  --dt_color-theme-surf-inv-sec: {{ darker_background }}99 !important;
  --dt_color-theme-surf-inv-ter: {{ foreground }}14 !important;
  --dt_color-theme-otl-pry: {{ foreground }}40 !important;
  --dt_color-theme-otl-inv-pry: {{ foreground }}38 !important;
  --dt_color-theme-otl-hgl-1: {{ accent }} !important;

  /* Legacy slack-kit tokens (comma-separated RGB) */
  --sk_primary_background: {{ background_rgb }} !important;
  --sk_primary_foreground: {{ foreground_rgb }} !important;
  --sk_inverted_background: {{ foreground_rgb }} !important;
  --sk_inverted_foreground: {{ background_rgb }} !important;
  --sk_foreground_min: {{ foreground_rgb }} !important;
  --sk_foreground_soft: {{ foreground_rgb }} !important;
  --sk_foreground_low: {{ foreground_rgb }} !important;
  --sk_foreground_mid: {{ foreground_rgb }} !important;
  --sk_foreground_high: {{ foreground_rgb }} !important;
  --sk_foreground_max: {{ foreground_rgb }} !important;
  --sk_foreground_min_solid: {{ mix_rgb background foreground 5% }} !important;
  --sk_foreground_soft_solid: {{ mix_rgb background foreground 6% }} !important;
  --sk_foreground_low_solid: {{ mix_rgb background foreground 13% }} !important;
  --sk_foreground_mid_solid: {{ mix_rgb background foreground 25% }} !important;
  --sk_foreground_high_solid: {{ mix_rgb background foreground 45% }} !important;
  --sk_foreground_max_solid: {{ mix_rgb background foreground 65% }} !important;
  --sk_highlight: {{ accent_rgb }} !important;
  --sk_highlight_accent: {{ accent_rgb }} !important;
  --sk_highlight_hover: {{ accent_rgb }} !important;
  --sk_secondary_highlight: {{ yellow_rgb }} !important;
}

/* Slack paints its workspace theme as a hard-coded gradient behind the window */
.p-theme_background {
  background: {{ dark_background }} !important;
}

::selection {
  background: {{ selection }} !important;
}
