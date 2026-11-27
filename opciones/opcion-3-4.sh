#!/bin/bash

cerrar_sesion30() {
    local limite_min="${LIMITE:-30}"
    local id uid usuario resto idle desde uptime_s inactivo_s encontrados=0

    echo "................................................"
    echo "       COMPROBAR SESIONES INACTIVAS"
    echo "................................................"

    if ! command -v loginctl >/dev/null 2>&1; then
        echo "loginctl no está disponible en este sistema."
        return 1
    fi

    if [[ ! "$limite_min" =~ ^[0-9]+$ ]]; then
        echo "Límite de inactividad inválido."
        return 1
    fi

    if [[ "${CERRAR_SESIONES:-0}" != 1 ]]; then
        echo "Modo de comprobación: no se cerrará ninguna sesión."
    fi

    uptime_s="$(cut -d. -f1 /proc/uptime)"

    while read -r id uid usuario resto; do
        [[ "$uid" =~ ^[0-9]+$ ]] || continue
        (( uid >= 1000 && uid < 65534 )) || continue
        [[ "$id" == "${XDG_SESSION_ID:-}" ]] && continue

        idle="$(loginctl show-session "$id" -p IdleHint --value 2>/dev/null)"
        desde="$(loginctl show-session "$id" -p IdleSinceHintMonotonic --value 2>/dev/null)"

        if [[ "$idle" == yes && "$desde" =~ ^[0-9]+$ && "$desde" -gt 0 ]]; then
            inactivo_s=$((uptime_s - desde / 1000000))
            if (( inactivo_s >= limite_min * 60 )); then
                encontrados=$((encontrados + 1))
                echo "Sesión $id | Usuario: $usuario | Inactiva: $((inactivo_s / 60)) minutos"
                if [[ "${CERRAR_SESIONES:-0}" == 1 ]]; then
                    if ! read -r -p "¿Cerrar esta sesión? (si/no): " respuesta </dev/tty; then
                        respuesta=no
                    fi
                    if [[ "$respuesta" == si ]]; then
                        loginctl terminate-session "$id" || echo "No se pudo cerrar la sesión $id."
                    fi
                fi
            fi
        fi
    done < <(loginctl list-sessions --no-legend 2>/dev/null)

    if (( encontrados == 0 )); then
        echo "No se detectaron sesiones que superen el límite de $limite_min minutos."
    fi
    echo "................................................"
}

usuarios_reales() {
    echo "................................................"
    echo "              USUARIOS REALES"
    echo "................................................"
    awk -F: '$3 >= 1000 && $3 < 65534 { printf "Usuario: %s | UID: %s\n", $1, $3 }' /etc/passwd
    echo "................................................"
}
