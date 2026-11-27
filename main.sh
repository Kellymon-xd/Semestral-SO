#!/bin/bash

BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" || exit 1

source "$BASE/config.sh" || exit 1
source "$BASE/opciones/opcion-1.sh" || exit 1
source "$BASE/opciones/opcion-2.sh" || exit 1
source "$BASE/opciones/opcion-3.sh" || exit 1
source "$BASE/opciones/opcion-3-4.sh" || exit 1
source "$BASE/opciones/opcion-5.sh" || exit 1
source "$BASE/opciones/opcion-6.sh" || exit 1
source "$BASE/opciones/opcion-7.sh" || exit 1

mkdir -p "$BASE/logs" "$BASE/reportes" || exit 1

BITACORA="$BASE/logs/eventos.txt"
touch "$BITACORA" || exit 1

PID_MONITOR=""

if declare -F monitorear > /dev/null; then
    monitorear > /dev/null 2>> "$BASE/logs/errores.txt" &
    PID_MONITOR=$!
fi

detener_monitor() {
    if [ -n "$PID_MONITOR" ]; then
        kill "$PID_MONITOR" 2>/dev/null
        wait "$PID_MONITOR" 2>/dev/null
    fi
}

trap detener_monitor EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

mostrar_panel() {
    echo "................................................"
    echo "     MONITOR DE SESIONES ACTIVAS Y AUDITORÍA"
    echo "................................................"
    echo "Fecha: $(date)"
    echo "Usuario: $USER"

    if [ -n "$PID_MONITOR" ] && kill -0 "$PID_MONITOR" 2>/dev/null; then
        echo "Estado: Vigilancia activa"
    else
        echo "Estado: Vigilancia no disponible"
    fi

    echo ""
    echo "............. SESIONES ACTIVAS ................."
    w -i

    echo ""
    echo "............. EVENTOS Y ALERTAS ................"

    if [ -s "$BITACORA" ]; then
        tail -n 5 "$BITACORA"
    else
        echo "No hay eventos registrados"
    fi

    echo ""
}

mostrar_menu() {
    echo "................................................"
    echo "                MENÚ PRINCIPAL"
    echo "................................................"
    echo "1 - Mostrar usuarios conectados actualmente"
    echo "2 - Conexiones registradas"
    echo "3 - Cierre de sesiones inactivas"
    echo "4 - Mostrar usuarios reales"
    echo "5 - Recursos totales del sistema"
    echo "6 - Espacio ocupado en directorios personales"
    echo "7 - Generar reporte para auditorías"
    echo "8 - Historial de vigilancia"
    echo "0 - Salir"
    echo "................................................"
}

while true
do
    clear

    mostrar_panel
    mostrar_menu

    read -r -t 10 -p "Escriba el numero de la opción a ejecutar: " opcion

    estado=$?

    if (( estado > 128 )); then
        continue
    elif (( estado != 0 )); then
        break
    fi

    clear

    case "$opcion" in
        1) detect_usr_conected ;;
        2) detectar_accesos ;;
        3) cerrar_inactivas ;;
        4) usuarios_reales ;;
        5) mostrar_recursos ;;
        6) espacio_personal ;;
        7) generar_reporte ;;
        8) cat "$BITACORA" ;;
        0) echo "Cerrando monitor..."; break ;;
        *) echo "Esta opcion no es valida" ;;
    esac

    echo ""
    echo "................................................"
    read -r -p "Presione Enter para continuar..." || break
done
