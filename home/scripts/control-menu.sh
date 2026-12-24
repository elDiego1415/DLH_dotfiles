#!/usr/bin/env bash

set -u

if pgrep -x wofi >/dev/null 2>&1; then
    pkill -x wofi
    exit 0
fi

choice=$(printf '%s\n' \
    '󰤨  Red y Wi-Fi' \
    '󰂯  Bluetooth' \
    '󰓃  Elegir salida de audio' \
    '󰍬  Silenciar micrófono' \
    '󰸉  Cambiar fondo' \
    '󰹑  Captura de pantalla' \
    '󰌾  Bloquear sesión' \
    '⏻  Energía' |
    wofi --dmenu --prompt 'Control') || exit 0

case "$choice" in
    '󰤨  Red y Wi-Fi') exec "$HOME/scripts/network-menu.sh" ;;
    '󰂯  Bluetooth') exec blueman-manager ;;
    '󰓃  Elegir salida de audio') exec kitty -e "$HOME/scripts/audio-output-menu.sh" ;;
    '󰍬  Silenciar micrófono') wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle ;;
    '󰸉  Cambiar fondo') exec "$HOME/scripts/wallpaper-menu.sh" ;;
    '󰹑  Captura de pantalla') exec hyprshot -m region ;;
    '󰌾  Bloquear sesión') exec "$HOME/scripts/hyprlock-current-wallpaper.sh" ;;
    '⏻  Energía')
        action=$(printf '%s\n' 'Bloquear' 'Cerrar sesión' 'Suspender' 'Reiniciar' 'Apagar' |
            wofi --dmenu --prompt 'Energía') || exit 0
        case "$action" in
            'Bloquear') exec "$HOME/scripts/hyprlock-current-wallpaper.sh" ;;
            'Cerrar sesión') hyprctl dispatch exit ;;
            'Suspender') systemctl suspend ;;
            'Reiniciar'|'Apagar')
                confirm=$(printf '%s\n' 'Cancelar' 'Confirmar' | wofi --dmenu --prompt "$action") || exit 0
                [[ "$confirm" == 'Confirmar' ]] || exit 0
                if [[ "$action" == 'Reiniciar' ]]; then systemctl reboot; else systemctl poweroff; fi
                ;;
        esac
        ;;
esac
