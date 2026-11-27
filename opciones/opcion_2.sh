#!/bin/bash
horaInicio=22
horaFin=6
redLocal="172."
archivoAlertas="alertas.txt"

detectar_Conexiones() {
    echo "Revisando conexiones..."

    who | while read usuario tty fecha hora ip
    do
        ip=$(echo $ip | tr -d '()')

        horaConexion=$(echo $hora | cut -d: -f1)

        if [ $horaConexion -ge $horaInicio ] || [ $horaConexion -lt $horaFin ]
        then
            echo "ALERTA: $usuario se conecto fuera de horario ($hora) en $tty" | tee -a $archivoAlertas
        fi

        if [ -n "$ip" ] && [[ $ip != $redLocal* ]]
        then
            echo "ALERTA: $usuario se conecto desde una IP externa ($ip) en $tty" | tee -a $archivoAlertas
        fi
    done

    echo "Revision terminada"
}

detectar_Conexiones
