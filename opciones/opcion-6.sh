#!/bin/bash

if [ $(id -u) -ne 0 ]; then
    echo "Error: Debes ejecutar el script con sudo"
    exit 1
fi

calcular_Espacio() {
echo "................................................"
echo "Espacio usado por usuarios en /home"

for carpeta in /home/*; do
    if [ -d "$carpeta" ]; then
        user=${carpeta#/home/}
        peso=$(du -sh "$carpeta" | awk '{print $1}')
        echo -e "$user\t\t$peso"
    fi
done

total=$(du -sh /home | cut -f1)
echo "................................................"
echo "Total de espacio usado en /home: $(du -sh /home | cut -f1)"
}

calcular_Espacio
