#!/bin/bash

monitorear() {
    local intervalo="${INTERVALO:-5}"
    local anterior actual

    [[ "$intervalo" =~ ^[1-9][0-9]*$ ]] || intervalo=5
    anterior="$(who | sort)"
    printf '[%s] Vigilancia iniciada\n' "$(date '+%F %T')" >> "$BITACORA"

    while true; do
        sleep "$intervalo" || return
        actual="$(who | sort)"
        if [[ "$actual" != "$anterior" ]]; then
            printf '[%s] Cambio detectado en sesiones activas\n' "$(date '+%F %T')" >> "$BITACORA"
            if [ -n "$actual" ]; then
                printf '%s\n' "$actual" >> "$BITACORA"
            else
                echo "Sin sesiones registradas" >> "$BITACORA"
            fi
            anterior="$actual"
        fi
    done
}
