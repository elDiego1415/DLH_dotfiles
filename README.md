# DLH dotfiles

Configuracion personal para Hyprland, Waybar, Kitty, Zsh y herramientas de terminal.

## Screenshots

<p align="center">
    <img src="assets/screenshots/2026-05-08-125227_hyprshot.png">
</p>

<p align="center">
     <img src="assets/screenshots/2026-05-08-125809_hyprshot.png">
</p>

## Estructura

- `home/`: archivos que se enlazan directamente en `$HOME` con GNU Stow.
- `home/.config/`: configuraciones de aplicaciones.
- `home/scripts/`: scripts personales usados por el entorno.
- `install.sh`: instalador simple basado en Stow.

## Instalacion

```bash
git clone git@github.com:elDiego1415/DLH_dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

El instalador ejecuta:

```bash
./install.sh --check  # simula los enlaces y detecta conflictos sin modificar archivos
./install.sh         # crea los enlaces
```

También admite `./install.sh --adopt` para adoptar archivos existentes. Esta opción puede modificar el repositorio y muestra un aviso antes de continuar; revisa antes los conflictos con `--check`. `--check` y `--adopt` no se pueden combinar. El instalador solo enlaza la configuración; no instala paquetes. Consulta `RESTORE.md` para el proceso completo.

## Incluye

- Shell: `.zshrc`, `.bashrc`, `.bash_profile`, `.gitconfig`
- Entorno grafico: `hypr`, `waybar`, `mako`, `wofi`, `gtk-3.0`, `xsettingsd`
- Terminal y CLI: `kitty`, `nvim`, `btop`, `fastfetch`, `yazi`, `lsd`, `lazygit`, `cava`
- Otros: `quickshell`, `waypaper`, `mpv`, scripts personales

## Atajos y control rápido

- `Super + Ctrl + Espacio` abre el centro de control de Wofi para red, Bluetooth, audio, fondos, capturas, bloqueo y energía.
- El icono de ajustes en Waybar abre el mismo menú.
- Waybar muestra uso de CPU, RAM y espacio de la partición raíz; pasa el cursor por RAM para ver el detalle.

## Restauracion

Consulta `RESTORE.md` para reinstalar paquetes y volver a enlazar la configuracion.
