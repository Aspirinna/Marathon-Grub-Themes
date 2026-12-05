#!/bin/sh
# Print a GRUB defaults fragment for an installed Marathon theme.
set -eu

usage() {
    cat <<'EOF'
Usage:
  sh select-theme.sh THEME [MODE]

Themes:
  Marathon-MapScreen, Marathon-NewCascadia, Marathon-TitleScreen, Marathon-UESC

Modes:
  auto (default)
  1600x900, 1920x1080, 2560x1440, 3840x2160
  1920x1200, 2560x1600, 3200x2000

The script prints settings for a theme under /boot/grub/themes.
It does not install files or update GRUB.
EOF
}

if [ "$#" -eq 1 ] && [ "$1" = "--help" ]; then
    usage
    exit 0
fi
if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    usage >&2
    exit 2
fi

case "$1" in
    Marathon-MapScreen|Marathon-NewCascadia|Marathon-TitleScreen|Marathon-UESC)
        theme=$1
        ;;
    *)
        printf 'Unknown theme: %s\n' "$1" >&2
        exit 2
        ;;
esac

mode=${2-auto}
case "$mode" in
    auto)            gfxmode=auto ;;
    1600x900)        gfxmode=1600x900,auto ;;
    1920x1080)       gfxmode=1920x1080,1600x900,auto ;;
    2560x1440)       gfxmode=2560x1440,1920x1080,auto ;;
    3840x2160)       gfxmode=3840x2160,2560x1440,1920x1080,auto ;;
    1920x1200)       gfxmode=1920x1200,1920x1080,auto ;;
    2560x1600)       gfxmode=2560x1600,1920x1200,1920x1080,auto ;;
    3200x2000)       gfxmode=3200x2000,2560x1600,1920x1200,1920x1080,auto ;;
    *)
        printf 'Unsupported mode: %s\n' "$mode" >&2
        exit 2
        ;;
esac

printf 'GRUB_THEME="/boot/grub/themes/%s/theme_adaptive.txt"\n' "$theme"
printf 'GRUB_GFXMODE="%s"\n' "$gfxmode"
printf 'GRUB_TERMINAL_OUTPUT="gfxterm"\n'
