#!/bin/bash

mostrar_recursos() {
    local cpu ram procesos

    cpu="$(ps -eo %cpu --no-headers | awk '{s += $1} END {printf "%.1f", s + 0}')"
    ram="$(free -m | awk '/^Mem:/ {printf "%.1f", ($3 / $2) * 100}')"
    procesos="$(ps -e --no-headers | wc -l)"

    echo "................................................"
    echo "          RECURSOS DEL SISTEMA"
    echo "................................................"
    echo "CPU de procesos (suma): $cpu %"
    echo "RAM utilizada: $ram %"
    echo "Procesos activos: $procesos"
    echo "................................................"
}
