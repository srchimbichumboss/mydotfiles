# 🖥️ mydotfiles — CachyOS

> Configuración completa de mi sistema CachyOS, lista para restaurar en cualquier momento.

## 💻 Sistema

| | |
|---|---|
| **OS** | CachyOS |
| **Kernel** | `7.1.3-2-cachyos` |
| **WM** | Hyprland |
| **Shell** | Fish |
| **Terminal** | Kitty |
| **CPU** | AMD Ryzen 7 7445HS |
| **GPU** | NVIDIA RTX 3050 6GB + AMD HawkPoint2 (hybrid) |
| **Drivers** | `nvidia-580xx-dkms 580.173.02` + Mesa 26.1.4 |

## 📦 Paquetes instalados

| | |
|---|---|
| Total | 1,559 |
| Explícitos | 272 |
| AUR | 30 |
| Flatpak | 3 (Heroic, VLC, Deadlock Mod Manager) |

Listas completas en `packages/`:
- `explicit.txt` — paquetes instalados manualmente
- `aur.txt` — paquetes AUR/externos
- `all.txt` — snapshot completo del sistema
- `flatpak.txt` — apps Flatpak

## 🎮 Stack de Gaming

| App | Versión |
|---|---|
| Steam | 1.0.0.86 |
| Wine Staging | 11.13 |
| Proton CachyOS Native | 11.0 |
| Heroic Games Launcher | 2.22.0 |
| gamemode | 1.8.2 |
| vkd3d-proton | 3.0.1 |
| protonup-qt | 2.15.1 |
| DXVK | instalado vía wine |

## 🗂️ Estructura

```
dotfiles/
├── install.sh                    ← Restaurar configs (ejecutar este)
├── packages/
│   ├── explicit.txt              ← pacman -Qe
│   ├── aur.txt                   ← pacman -Qm
│   ├── all.txt                   ← pacman -Q (snapshot completo)
│   ├── flatpak.txt               ← flatpak list
│   ├── system-info.txt           ← info del hardware
│   └── install-packages.sh       ← reinstalar paquetes
└── config/
    ├── hypr/                     ← Hyprland (keybinds, wallpaper, temas)
    ├── waybar/                   ← Barra de estado
    ├── rofi/                     ← Lanzador de apps
    ├── fish/                     ← Fish shell + funciones
    ├── kitty/                    ← Terminal
    ├── fastfetch/                ← Info del sistema (neofetch moderno)
    ├── gtk-3.0/                  ← Tema GTK3
    ├── gtk-4.0/                  ← Tema GTK4
    ├── gtk-2.0/                  ← GTK2
    ├── cava/                     ← Visualizador de audio
    ├── spicetify/                ← Tema Spotify
    ├── obs-studio/               ← OBS Studio
    ├── caelestia/                ← Caelestia Shell
    ├── quickshell/               ← Quickshell
    ├── micro/                    ← Editor de texto
    ├── autostart/                ← Apps al inicio de sesión
    └── environment.d/            ← Variables de entorno
```

## 🔧 Cómo restaurar

### Opción 1: Restauración completa (sistema nuevo)

```bash
# 1. Clonar el repositorio
git clone https://github.com/srchimbichumboss/mydotfiles.git ~/dotfiles

# 2. Instalar todos los paquetes
bash ~/dotfiles/packages/install-packages.sh

# 3. Restaurar configuraciones
bash ~/dotfiles/install.sh
```

### Opción 2: Solo restaurar configuraciones

```bash
git clone https://github.com/srchimbichumboss/mydotfiles.git ~/dotfiles
bash ~/dotfiles/install.sh
```

### Después de restaurar

```bash
# Recargar Hyprland
hyprctl reload

# Recargar Fish shell
source ~/.config/fish/config.fish

# Reaplicar tema Spotify
spicetify apply
```

## ⌨️ Atajos de teclado (Hyprland)

| Atajo | Acción |
|---|---|
| `SUPER + Q` | Abrir Kitty |
| `SUPER + C` | Cerrar ventana |
| `SUPER + V` | Flotante |
| `SUPER + R` | Launcher (Wofi) |
| `SUPER + M` | Salir de Hyprland |
| `SUPER + 1-5` | Cambiar workspace |
| `SUPER + Scroll` | Cambiar workspace |
| `Print` | Captura de pantalla (área) |
| `SUPER + W` | Cambiar wallpaper |

## ⚠️ Notas importantes

- **Privacidad**: No se incluyen contraseñas, claves SSH/GPG, historial de comandos, ni sesiones de navegadores.
- **GPU Híbrida**: El sistema usa NVIDIA Optimus. Para juegos usa `prime-run %command%` en Steam.
- **Spicetify**: Requiere que Spotify esté instalado antes de aplicar el tema.
- **Fish config**: La config base viene de `cachyos-fish-config`, asegúrate de tener ese paquete instalado.

## 📅 Última actualización

Backup generado el: **12 de Agosto de 2026**
