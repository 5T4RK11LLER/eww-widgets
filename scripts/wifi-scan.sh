#!/usr/bin/env bash
nmcli device wifi rescan &>/dev/null
sleep 0.5
nmcli -t -f active,ssid,signal,security dev wifi 2>/dev/null | awk -F: '
{
    ssid = $2
    if (ssid == "" || ssid == "--") next
    if (!(ssid in max_sig) || $3 > max_sig[ssid]) {
        max_sig[ssid] = $3
        active[ssid] = $1
        sec[ssid] = $4
    }
}
END {
    print "["
    first = 1
    for (s in max_sig) {
        if (!first) print ","
        first = 0
        act = (active[s] == "yes" ? "true" : "false")
        gsub(/"/, "\\\"", s)
        printf "  {\"ssid\": \"%s\", \"signal\": \"%s\", \"security\": \"%s\", \"active\": %s}", s, max_sig[s], sec[s], act
    }
    print "]"
}'