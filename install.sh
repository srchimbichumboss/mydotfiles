#!/usr/bin/env bash
# ============================================================
#  install.sh — Restaurar dotfiles completos CachyOS
#  Repositorio: https://github.com/srchimbichumboss/mydotfiles
#  Sistema: CachyOS | Hyprland | Fish | Kitty | RTX 3050
# ============================================================
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"
HOME_DIR="$HOME"

echo "╔══════════════════════════════════════════════════════════╗"
echo "║   🔧 Restaurando dotfiles CachyOS — srchimbichumboss     ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# ── Función de backup seguro ──────────────────────────────
backup_if_exists() {
  local target="$1"
  if [ -e "$target" ]; then
    local backup="${target}.bak_$(date +%s)"
    echo "   ⚠ Backup: $target → $backup"
    mv "$target" "$backup"
  fi
}

# ── Función de enlace simbólico ───────────────────────────
link_config() {
  local src="$1"
  local dst="$2"
  if [ -e "$DOTFILES_DIR/$src" ]; then
    backup_if_exists "$dst"
    mkdir -p "$(dirname "$dst")"
    cp -r "$DOTFILES_DIR/$src" "$dst"
    echo "   ✓ $src → $dst"
  fi
}

echo "[1/9] 🖥  Hyprland..."
link_config "config/hypr/hyprland.conf"    "$CONFIG_DIR/hypr/hyprland.conf"
link_config "config/hypr/hyprpaper.conf"   "$CONFIG_DIR/hypr/hyprpaper.conf"
link_config "config/hypr/autostart.conf"   "$CONFIG_DIR/hypr/autostart.conf"
link_config "config/hypr/scheme"           "$CONFIG_DIR/hypr/scheme"

echo ""
echo "[2/9] 📊 Waybar + Rofi..."
link_config "config/waybar/config.jsonc"   "$CONFIG_DIR/waybar/config.jsonc"
link_config "config/waybar/style.css"      "$CONFIG_DIR/waybar/style.css"
link_config "config/rofi/config.rasi"      "$CONFIG_DIR/rofi/config.rasi"

echo ""
echo "[3/9] 🐟 Fish Shell..."
link_config "config/fish/config.fish"      "$CONFIG_DIR/fish/config.fish"
# Functions
for f in "$DOTFILES_DIR/config/fish/functions/"*.fish; do
  [ -f "$f" ] && cp "$f" "$CONFIG_DIR/fish/functions/" 2>/dev/null && echo "   ✓ fish function: $(basename $f)"
done
# conf.d
for f in "$DOTFILES_DIR/config/fish/conf.d/"*.fish; do
  [ -f "$f" ] && cp "$f" "$CONFIG_DIR/fish/conf.d/" 2>/dev/null && echo "   ✓ fish conf.d: $(basename $f)"
done

echo ""
echo "[4/9] 💻 Terminal (Kitty + Micro)..."
link_config "config/kitty/kitty.conf"      "$CONFIG_DIR/kitty/kitty.conf"
link_config "config/micro"                 "$CONFIG_DIR/micro"

echo ""
echo "[5/9] 🎨 Temas GTK..."
link_config "config/gtk-3.0/settings.ini"  "$CONFIG_DIR/gtk-3.0/settings.ini"
link_config "config/gtk-3.0/gtk.css"       "$CONFIG_DIR/gtk-3.0/gtk.css"
link_config "config/gtk-4.0/gtk.css"       "$CONFIG_DIR/gtk-4.0/gtk.css"
link_config "config/gtk-2.0/gtkfilechooser.ini" "$CONFIG_DIR/gtk-2.0/gtkfilechooser.ini"
link_config "config/QtProject.conf"        "$CONFIG_DIR/QtProject.conf"

echo ""
echo "[6/9] 🎵 Audio & Visualizador (CAVA + Spicetify + OBS)..."
link_config "config/cava"                  "$CONFIG_DIR/cava"
link_config "config/spicetify"             "$CONFIG_DIR/spicetify"
link_config "config/obs-studio"            "$CONFIG_DIR/obs-studio"

echo ""
echo "[7/9] 🚀 Sistema (Fastfetch, Autostart, Environment)..."
link_config "config/fastfetch"             "$CONFIG_DIR/fastfetch"
link_config "config/autostart"             "$CONFIG_DIR/autostart"
link_config "config/environment.d"         "$CONFIG_DIR/environment.d"
link_config "config/mimeapps.list"         "$CONFIG_DIR/mimeapps.list"
link_config "config/user-dirs.dirs"        "$CONFIG_DIR/user-dirs.dirs"

echo ""
echo "[8/9] 🎭 Caelestia Shell + Quickshell..."
link_config "config/caelestia"             "$CONFIG_DIR/caelestia"
link_config "config/quickshell"            "$CONFIG_DIR/quickshell"

echo ""
echo "[9/9] 🏠 Archivos home (ASCII art, scripts, bash)..."
mkdir -p "$HOME_DIR/.ascii_art"
cp -r "$DOTFILES_DIR/home/ascii_art/"* "$HOME_DIR/.ascii_art/" 2>/dev/null || true
mkdir -p "$HOME_DIR/.ascii_images"
cp -r "$DOTFILES_DIR/home/ascii_images/"* "$HOME_DIR/.ascii_images/" 2>/dev/null || true
link_config "home/.bashrc"                 "$HOME_DIR/.bashrc"
link_config "home/.bash_profile"           "$HOME_DIR/.bash_profile"
# Scripts
if [ -d "$DOTFILES_DIR/home/bin" ]; then
  mkdir -p "$HOME_DIR/bin"
  cp "$DOTFILES_DIR/home/bin/"* "$HOME_DIR/bin/" 2>/dev/null || true
  chmod +x "$HOME_DIR/bin/"* 2>/dev/null || true
  echo "   ✓ Scripts ~/bin/"
fi

echo ""
echo "════════════════════════════════════════════════════════════"
echo "✅ Dotfiles restaurados correctamente!"
echo ""
echo "📦 Para reinstalar TODOS los paquetes:"
echo "   bash $DOTFILES_DIR/packages/install-packages.sh"
echo ""
echo "🔄 Para aplicar cambios de Hyprland:"
echo "   hyprctl reload"
echo ""
echo "🐟 Para recargar Fish:"
echo "   source ~/.config/fish/config.fish"
echo ""
echo "🎵 Para reaplicar Spicetify:"
echo "   spicetify apply"
echo ""
echo "⚠  Reinicia la sesión o el sistema para ver todos los cambios."
echo "════════════════════════════════════════════════════════════"
