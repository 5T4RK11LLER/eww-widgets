#!/usr/bin/env bash
SSID="$1"
PASSWORD="$2"

# Asegurar que eww esté en el PATH
export PATH="$HOME/.local/bin:/usr/local/bin:/usr/bin:$PATH"

eww update wifi_feedback_msg="Conectando a $SSID..."

# Eliminar conexión previa con el mismo nombre para evitar conflictos de claves antiguas
nmcli connection delete "$SSID" &>/dev/null

# Intentar conectar y capturar la salida
if [ -n "$PASSWORD" ]; then
    OUTPUT=$(nmcli device wifi connect "$SSID" password "$PASSWORD" 2>&1)
else
    OUTPUT=$(nmcli device wifi connect "$SSID" 2>&1)
fi

STATUS=$?

if [ $STATUS -eq 0 ]; then
    eww update wifi_feedback_msg="¡Conectado exitosamente!"
    sleep 1.5
    eww update wifi_selected_ssid=""
    eww update wifi_password=""
    eww update wifi_feedback_msg=""
else
    # Mostrar error específico si la clave es muy corta o incorrecta
    if echo "$OUTPUT" | grep -qiE "secrets|password|802-11-wireless-security|key"; then
        eww update wifi_feedback_msg="Error: Contraseña incorrecta"
    else
        eww update wifi_feedback_msg="Error al conectar (clave inválida o sin respuesta)"
    fi
fi