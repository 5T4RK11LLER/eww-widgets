#!/usr/bin/env bash

# Directorio de runtime del usuario actual
export XDG_RUNTIME_DIR="/run/user/$(id -u)"

# Detectar la instancia activa de Hyprland y Wayland
export HYPRLAND_INSTANCE_SIGNATURE="$(ls -t "$XDG_RUNTIME_DIR/hypr/" 2>/dev/null | head -n 1)"
export WAYLAND_DISPLAY="$(ls -t "$XDG_RUNTIME_DIR/" 2>/dev/null | grep -m 1 '^wayland-')"

# Ejecutar el cierre de sesión usando la sintaxis de Lua en Hyprland
if command -v hyprctl &> /dev/null && [ -n "$HYPRLAND_INSTANCE_SIGNATURE" ]; then
    hyprctl dispatch 'hl.dsp.exit()'
else
    # Respaldo mediante systemd si hyprctl no responde
    SESSION_ID="${XDG_SESSION_ID:-$(loginctl list-sessions --no-legend | grep $(whoami) | awk '{print $1}' | head -n 1)}"
    loginctl terminate-session "$SESSION_ID"
fi