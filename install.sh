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
for f in "$DOTFILES_DIR/config/fish/functions/"*.fish; do
  [ -f "$f" ] && cp "$f" "$CONFIG_DIR/fish/functions/" 2>/dev/null && echo "   ✓ fish function: $(basename $f)"
done
for f in "$DOTFILES_DIR/config/fish/conf.d/"*.fish; do
  [ -f "$f" ] && cp "$f" "$CONFIG_DIR/fish/conf.d/" 2>/dev/null && echo "   ✓ fish conf.d: $(basename $f)"
done

echo ""
echo "[4/9] 💻 Terminal (Kitty + Micro)..."
link_config "config/kitty/kitty.conf"      "$CONFIG_DIR/kitty/kitty.conf"
link_config "config/micro"                 "$CONFIG_DIR/micro"

echo ""
echo "[5/9] 🎨 Temas GTK + dconf (iconos Papirus-Dark, cursor, color-scheme)..."
link_config "config/gtk-3.0/settings.ini"  "$CONFIG_DIR/gtk-3.0/settings.ini"
link_config "config/gtk-3.0/gtk.css"       "$CONFIG_DIR/gtk-3.0/gtk.css"
link_config "config/gtk-4.0/gtk.css"       "$CONFIG_DIR/gtk-4.0/gtk.css"
link_config "config/gtk-2.0/gtkfilechooser.ini" "$CONFIG_DIR/gtk-2.0/gtkfilechooser.ini"
link_config "config/QtProject.conf"        "$CONFIG_DIR/QtProject.conf"
link_config "config/dolphinrc"             "$CONFIG_DIR/dolphinrc"
link_config "config/filetypesrc"           "$CONFIG_DIR/filetypesrc"
link_config "config/kwalletrc"             "$CONFIG_DIR/kwalletrc"
link_config "config/kiorc"                 "$CONFIG_DIR/kiorc"
if command -v dconf &>/dev/null && [ -f "$DOTFILES_DIR/config/dconf/user.conf" ]; then
  dconf load / < "$DOTFILES_DIR/config/dconf/user.conf" 2>/dev/null && echo "   ✓ dconf (tema adw-gtk3-dark, iconos Papirus-Dark, cursor)"
fi

echo ""
echo "[6/9] 🎵 Audio & Visualizador (CAVA + Spicetify + OBS + Ardour + Audacity)..."
link_config "config/cava"                  "$CONFIG_DIR/cava"
link_config "config/spicetify"             "$CONFIG_DIR/spicetify"
link_config "config/obs-studio"            "$CONFIG_DIR/obs-studio"
link_config "config/ardour9"               "$CONFIG_DIR/ardour9"
link_config "config/audacity"              "$CONFIG_DIR/audacity"

echo ""
echo "[7/9] 🚀 Sistema (Fastfetch, Autostart, Environment, Waypaper, Fuzzel)..."
link_config "config/fastfetch"             "$CONFIG_DIR/fastfetch"
link_config "config/autostart"             "$CONFIG_DIR/autostart"
link_config "config/environment.d"         "$CONFIG_DIR/environment.d"
link_config "config/mimeapps.list"         "$CONFIG_DIR/mimeapps.list"
link_config "config/user-dirs.dirs"        "$CONFIG_DIR/user-dirs.dirs"
link_config "config/waypaper"              "$CONFIG_DIR/waypaper"
link_config "config/fuzzel"                "$CONFIG_DIR/fuzzel"
link_config "config/shelly/config.json"    "$CONFIG_DIR/shelly/config.json"
link_config "config/octopi"                "$CONFIG_DIR/octopi"

echo ""
echo "[8/9] 🎭 Caelestia Shell + Quickshell + Zed..."
link_config "config/caelestia"             "$CONFIG_DIR/caelestia"
link_config "config/quickshell"            "$CONFIG_DIR/quickshell"
link_config "config/zed"                   "$CONFIG_DIR/zed"

echo ""
echo "[9/9] 🎮 Gaming + Discord + Apps..."
link_config "config/heroic/config.json"    "$CONFIG_DIR/heroic/config.json"
link_config "config/qBittorrent"           "$CONFIG_DIR/qBittorrent"
link_config "config/antimicrox"            "$CONFIG_DIR/antimicrox"
link_config "config/vesktop/themes"        "$CONFIG_DIR/vesktop/themes"
link_config "config/BetterDiscord/themes"  "$CONFIG_DIR/BetterDiscord/themes"
link_config "config/Equicord/themes"       "$CONFIG_DIR/Equicord/themes"

echo ""
echo "[+] 💻 VSCode / Code-OSS (settings + extensiones)..."
link_config "config/vscode/settings.json"  "$CONFIG_DIR/Code - OSS/User/settings.json"
link_config "config/vscode/keybindings.json" "$CONFIG_DIR/Code - OSS/User/keybindings.json"
if command -v code &>/dev/null && [ -f "$DOTFILES_DIR/config/vscode/extensions.txt" ]; then
  echo "   Instalando extensiones VSCode (GitHub Copilot, Python, Java, etc.)..."
  while IFS= read -r ext; do
    [ -n "$ext" ] && code --install-extension "$ext" --force 2>/dev/null && echo "   ✓ $ext"
  done < "$DOTFILES_DIR/config/vscode/extensions.txt"
fi

echo ""
echo "[+] 📊 Monitor tools (Btop caelestia theme, Htop, Nvtop)..."
link_config "config/btop"                 "$CONFIG_DIR/btop"
link_config "config/htop/htoprc"          "$CONFIG_DIR/htop/htoprc"
link_config "config/nvtop/nvtop.colors"   "$CONFIG_DIR/nvtop/nvtop.colors"

echo ""
echo "[+] 🏠 Archivos home (ASCII art, scripts, bash)..."
mkdir -p "$HOME_DIR/.ascii_art"
cp -r "$DOTFILES_DIR/home/ascii_art/"* "$HOME_DIR/.ascii_art/" 2>/dev/null || true
mkdir -p "$HOME_DIR/.ascii_images"
cp -r "$DOTFILES_DIR/home/ascii_images/"* "$HOME_DIR/.ascii_images/" 2>/dev/null || true
link_config "home/.bashrc"                 "$HOME_DIR/.bashrc"
link_config "home/.bash_profile"           "$HOME_DIR/.bash_profile"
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
echo "🎨 Temas activos restaurados:"
echo "   GTK:    adw-gtk3-dark"
echo "   Iconos: Papirus-Dark"
echo "   VSCode: GitHub Theme + Charmed Nest Icons"
echo "   Micro:  catppuccin-macchiato"
echo "   Btop:   caelestia"
echo "   Nvtop:  custom dark"
echo ""
echo "⚠  Reinicia la sesión o el sistema para ver todos los cambios."
echo "════════════════════════════════════════════════════════════"
