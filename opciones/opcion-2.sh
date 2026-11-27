#!/bin/bash

detectar_Conexiones() {
    local hora_inicio="${HORA_INICIO:-22}"
    local hora_fin="${HORA_FIN:-6}"
    local red_local="${RED_LOCAL:-192.168.1.}"
    local usuario tty fecha hora origen restante ip hora_num mensaje
    local conexiones=0 alertas=0

    echo "................................................"
    echo "             CONEXIONES REGISTRADAS"
    echo "................................................"

    while read -r usuario tty fecha hora origen restante; do
        [ -n "$usuario" ] || continue
        conexiones=$((conexiones + 1))
        echo "$usuario | $tty | $fecha $hora | ${origen:-local}"

        if [[ "$hora" =~ ^([0-9]{2}):[0-9]{2} ]]; then
            hora_num=$((10#${BASH_REMATCH[1]}))
            if (( hora_num >= hora_inicio || hora_num < hora_fin )); then
                mensaje="ALERTA: $usuario se conectó fuera del horario ($hora) en $tty"
                echo "$mensaje"
                printf '[%s] %s\n' "$(date '+%F %T')" "$mensaje" >> "$BITACORA"
                alertas=$((alertas + 1))
            fi
        fi

        ip="${origen#\(}"
        ip="${ip%\)}"
        if [[ -n "$ip" && "$ip" != :* && "$ip" != "localhost" && "$ip" != "127.0.0.1" && "$ip" != ::1 && "$ip" != "$red_local"* ]]; then
            mensaje="ALERTA: $usuario se conectó desde una dirección externa ($ip) en $tty"
            echo "$mensaje"
            printf '[%s] %s\n' "$(date '+%F %T')" "$mensaje" >> "$BITACORA"
            alertas=$((alertas + 1))
        fi
    done < <(who)

    if (( conexiones == 0 )); then
        echo "No se encontraron sesiones registradas actualmente."
    fi
    echo "Conexiones: $conexiones | Alertas: $alertas"
    echo "................................................"
}
