# charbOS branding: remaining work

charbOS is applied as user customisation on stock Omarchy, not as a fork. The
mono Spark (`logo/spark-mono.svg`, `currentColor`) is used wherever the theme
can colour it, so the branding follows the active theme.

## Done

| Where | How |
|---|---|
| Bar menu button | `~/.config/omarchy/plugins/nicholas.charbos-menu` (Spark drawn as a QML Shape in the bar foreground; opens the stock `omarchy.menu`) |
| About + screensaver | `~/.config/omarchy/branding/{about,screensaver}.txt` (mono ASCII from `spark-mono.svg` / wordmark) |
| Retro 82 Forest wallpaper | `~/.config/omarchy/themes/retro-82-forest/backgrounds/charbos.webp` replaces `omarchy.webp` (4K, Spark only, rendered from `spark.svg` with theme colours: arc `foreground` `#f6dcac`, dot `accent` `#faa968`, on `background` `#0b1a10`) |
| Ember theme | `~/.config/omarchy/themes/ember/` (optional, not the default) |
| Plymouth splash + LUKS unlock | `~/.local/bin/charbos-boot-theme` → `omarchy plymouth set` with a mono Spark + wordmark in the current theme colours |
| Limine boot menu | same script: `interface_branding: charbOS` + theme colours in `/boot/limine.conf` |

Boot screens are set once; rerun `charbos-boot-theme` after a theme change to update them.
`omarchy refresh limine` / `omarchy plymouth reset` revert them.

## Not done

- **Plymouth ember pulse** (dot fading 1 → 0.55 → 1 with halo, 2.4 s): needs a custom Plymouth script theme instead of `omarchy plymouth set`. Static for v1.
- **Limine entry names** (`charbOS`, `charbOS — snapshot <date>`, …): `limine-snapper-sync` matches entries by OS name; rename only together with `TARGET_OS_NAME` / a `machine-id` comment.
- **`/etc/os-release` NAME/PRETTY_NAME**: pending decision (affects fastfetch, app user agents, and Limine entry targeting; keep `ID=omarchy`).
- **SDDM login** (`reference/screens/Login.png`): skipped, SDDM autologins after disk unlock so no greeter is shown.
- **Fonts**: Space Grotesk / JetBrains Mono not installed; the wordmark is used as an image everywhere.
- **Installer screens**: not designed yet.
- **Menu labels "Omarchy" (Learn, Update) and "Pending Omarchy Updates"**: intentionally kept, they name the real upstream product.
