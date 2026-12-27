#!/bin/bash
# common.sh - gemeinsame Einrichtung fuer alle Maschinen im Lab
set -e

# Namen der Lab-Maschinen in /etc/hosts eintragen (mehrfach ausfuehrbar)
add_host() {
    local ip="$1" name="$2"
    if ! grep -q " $name\$" /etc/hosts; then
        echo "$ip $name" >> /etc/hosts
        echo "Eingetragen: $ip $name"
    fi
}

add_host 192.168.56.11 debian
add_host 192.168.56.12 rocky

echo "Maschine: $(hostname), System: $(. /etc/os-release && echo "$PRETTY_NAME")"