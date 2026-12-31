#!/usr/bin/env bash

# Exportar variables de entorno de Wayland
export XDG_RUNTIME_DIR="/run/user/$(id -u)"
export WAYLAND_DISPLAY="$(ls -t "$XDG_RUNTIME_DIR/" 2>/dev/null | grep -m 1 '^wayland-')"

# Bloquear la pantalla con hyprlock
hyprlock &

# Breve pausa para que se cargue la interfaz negra
sleep 0.5

# Suspender el equipo (esto corta la señal de video y apaga los monitores)
systemctl suspend