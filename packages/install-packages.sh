#!/usr/bin/env bash
# ============================================================
#  install-packages.sh — Reinstalar paquetes CachyOS
#  Sistema: CachyOS | Kernel: 7.1.3-2-cachyos
# ============================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "╔══════════════════════════════════════════════════════╗"
echo "║         Restaurando paquetes CachyOS                 ║"
echo "╚══════════════════════════════════════════════════════╝"

# ── 1. Actualizar sistema primero ─────────────────────────
echo ""
echo "[1/4] Actualizando sistema..."
sudo pacman -Syu --noconfirm

# ── 2. Instalar yay si no está ───────────────────────────
if ! command -v yay &>/dev/null; then
  echo "[2/4] Instalando yay (AUR helper)..."
  sudo pacman -S --noconfirm git base-devel
  git clone https://aur.archlinux.org/yay.git /tmp/yay
  (cd /tmp/yay && makepkg -si --noconfirm)
  rm -rf /tmp/yay
else
  echo "[2/4] yay ya instalado: $(yay --version | head -1)"
fi

# ── 3. Instalar paquetes oficiales ───────────────────────
echo ""
echo "[3/4] Instalando paquetes del repositorio oficial..."
# Extraer solo nombres (sin versión) de explicit.txt
awk '{print $1}' "$SCRIPT_DIR/explicit.txt" | \
  grep -v "^#" | \
  xargs sudo pacman -S --noconfirm --needed 2>/dev/null || true

# ── 4. Instalar paquetes AUR ──────────────────────────────
echo ""
echo "[4/4] Instalando paquetes AUR..."
awk '{print $1}' "$SCRIPT_DIR/aur.txt" | \
  grep -v "^#" | \
  xargs yay -S --noconfirm --needed 2>/dev/null || true

# ── 5. Flatpak ────────────────────────────────────────────
if command -v flatpak &>/dev/null && [ -s "$SCRIPT_DIR/flatpak.txt" ]; then
  echo ""
  echo "[+] Instalando Flatpaks..."
  # Heroic Games Launcher
  flatpak install --noninteractive flathub com.heroicgameslauncher.hgl 2>/dev/null || true
  # VLC
  flatpak install --noninteractive flathub org.videolan.VLC 2>/dev/null || true
fi

echo ""
echo "✅ Paquetes restaurados. Reinicia el sistema para aplicar todo."
echo "   Luego ejecuta: bash ~/dotfiles/install.sh"

# ── VSCode / Code-OSS Extensions ─────────────────────────
if command -v code &>/dev/null && [ -f "$SCRIPT_DIR/../config/vscode/extensions.txt" ]; then
  echo ""
  echo "[+] Instalando extensiones de VSCode/Code-OSS..."
  while IFS= read -r ext; do
    [ -n "$ext" ] && code --install-extension "$ext" --force 2>/dev/null && echo "   ✓ $ext"
  done < "$SCRIPT_DIR/../config/vscode/extensions.txt"
fi

# ── Spicetify (tema Spotify) ──────────────────────────────
if command -v spicetify &>/dev/null; then
  echo ""
  echo "[+] Aplicando tema Spicetify..."
  spicetify apply 2>/dev/null || true
fi

# ── Dconf (temas GTK, iconos Papirus-Dark, cursor) ────────
if command -v dconf &>/dev/null && [ -f "$SCRIPT_DIR/../config/dconf/user.conf" ]; then
  echo ""
  echo "[+] Restaurando dconf (temas, iconos, cursor)..."
  dconf load / < "$SCRIPT_DIR/../config/dconf/user.conf" 2>/dev/null || true
  echo "   ✓ Dconf restaurado (tema: adw-gtk3-dark, iconos: Papirus-Dark)"
fi
