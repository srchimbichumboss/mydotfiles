#!/usr/bin/env bash
set -euo pipefail

WALLPAPER_DIR="$HOME/Wallpapers"
IMG=$(find "$WALLPAPER_DIR" -type f -iregex '.*\.\(jpg\|jpeg\|png\)' | shuf -n1 || true)
[ -z "$IMG" ] && exit 0

if command -v swww >/dev/null 2>&1; then
  swww img "$IMG"
elif command -v hyprpaper >/dev/null 2>&1; then
  hyprpaper --set "$IMG"
elif command -v feh >/dev/null 2>&1; then
  feh --bg-scale "$IMG"
else
  # fallback: notify and exit
  echo "No swww/hyprpaper/feh found; instala uno para aplicar wallpapers"
  exit 1
fi
