#!/bin/bash

calcular_Espacio() {
    local carpeta usuario peso

    echo "................................................"
    echo "      ESPACIO EN DIRECTORIOS PERSONALES"
    echo "................................................"

    for carpeta in /home/*; do
        [ -d "$carpeta" ] || continue
        usuario="${carpeta##*/}"
        if peso="$(du -sh "$carpeta" 2>/dev/null | cut -f1)" && [ -n "$peso" ]; then
            printf '%s: %s\n' "$usuario" "$peso"
        else
            printf '%s: no disponible (permisos insuficientes)\n' "$usuario"
        fi
    done

    echo "................................................"
}
