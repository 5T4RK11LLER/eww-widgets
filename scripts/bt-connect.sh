#!/usr/bin/env bash
MAC="$1"
NAME="$2"

export PATH="$HOME/.local/bin:/usr/local/bin:/usr/bin:$PATH"

# Comprobar si ya está conectado para alternar (conectar / desconectar)
if bluetoothctl info "$MAC" | grep -q "Connected: yes"; then
    eww update bt_feedback_msg="Desconectando $NAME..."
    if bluetoothctl disconnect "$MAC" &>/dev/null; then
        eww update bt_feedback_msg="Desconectado de $NAME"
    else
        eww update bt_feedback_msg="Error al desconectar"
    fi
else
    eww update bt_feedback_msg="Conectando a $NAME..."
    # Confiar y emparejar por si es un dispositivo nuevo
    bluetoothctl trust "$MAC" &>/dev/null
    bluetoothctl pair "$MAC" &>/dev/null
    
    if bluetoothctl connect "$MAC" &>/dev/null; then
        eww update bt_feedback_msg="¡Conectado a $NAME!"
    else
        eww update bt_feedback_msg="Error al conectar con $NAME"
    fi
fi

# Actualizar la lista de dispositivos y limpiar el mensaje tras 2 segundos
eww update bt_devices="$(~/.config/eww/scripts/bt-scan.sh)"
sleep 2
eww update bt_feedback_msg=""