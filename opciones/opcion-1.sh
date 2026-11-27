#!/bin/bash

detect_usr_conected() {
    echo "................................................"
    echo "    LISTA DE USUARIOS CONECTADOS ACTUALMENTE"
    echo "................................................"
    echo "Fecha: $(date)"
    echo ""

    who -uH

    echo ""
    echo "Total de sesiones conectadas: $(who | wc -l)"
    echo "................................................"
}
