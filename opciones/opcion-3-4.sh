#!/bin/bash
#Opcion 3 para cerrar sesiones automaticamente de sesiones inactivas despues de 30 minutos
cerrar_sesion30() {
    local limite="${LIMITE:-1800}"
    local id uid usuario resto hora_inicio inicio_seg ahora_seg duracion

    loginctl list-sessions --no-legend | while read -r id uid usuario resto; do

        if [ "$uid" -lt 1000 ] || [ "$uid" -ge 65534 ]; then
            continue
        fi

        hora_inicio=$(loginctl show-session "$id" -p Timestamp --value)
        inicio_seg=$(date -d "$hora_inicio" +%s)
        ahora_seg=$(date +%s)
        duracion=$((ahora_seg - inicio_seg))

        if [ "$duracion" -gt "$limite" ]; then
            echo "Cerrando sesión $id de $usuario ($duracion s)"
            loginctl terminate-session "$id"
        fi
    done
}
#Opcion 4 filtrado automatico de sesiones de usuarios reales
usuarios_reales() {
    awk -F: '$3 >= 1000 && $3 < 65534 { print $1 }' /etc/passwd
}

