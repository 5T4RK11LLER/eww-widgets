#!/usr/bin/env bash
# Iniciar un escaneo rápido de 3 segundos en segundo plano si está encendido
if bluetoothctl show | grep -q "Powered: yes"; then
    timeout 3s bluetoothctl scan on &>/dev/null
fi

# Obtener dispositivos detectados y formatearlos en JSON
bluetoothctl devices | while read -r _ mac name; do
    if [ -z "$mac" ] || [ -z "$name" ]; then continue; fi
    
    # Verificar si está conectado o emparejado
    info=$(bluetoothctl info "$mac" 2>/dev/null)
    if echo "$info" | grep -q "Connected: yes"; then
        connected="true"
    else
        connected="false"
    fi

    # Escapar comillas en el nombre
    safe_name=$(echo "$name" | sed 's/"/\\"/g')
    echo "{\"mac\": \"$mac\", \"name\": \"$safe_name\", \"connected\": $connected}"
done | awk '
BEGIN { print "["; first=1 }
{
    if (!first) print ","
    first=0
    printf "  %s", $0
}
END { print "\n]" }'