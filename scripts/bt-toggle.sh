#!/usr/bin/env bash
export PATH="$HOME/.local/bin:/usr/local/bin:/usr/bin:$PATH"

if bluetoothctl show | grep -q "Powered: yes"; then
    bluetoothctl power off &>/dev/null
    eww update bt_power=false
else
    rfkill unblock bluetooth
    bluetoothctl power on &>/dev/null
    eww update bt_power=true
fi