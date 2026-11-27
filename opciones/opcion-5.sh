#!/bin/bash

mostrar_recursos(){

cpu=0
ram=0

for x in $(ps -eo %cpu --no-headers)
do
    cpu=$(echo "$cpu + $x" | bc)
done

for x in $(ps -eo %mem --no-headers)
do
    ram=$(echo "$ram + $x" | bc)
done

procesos=$(ps -e --no-headers | wc -l)

echo "CPU: $cpu %"
echo "RAM: $ram %"
echo "Procesos: $procesos"

}

while true
do
    clear
    
    echo "-----------------------------------"
    echo "  MONITOR DE RECURSOS DEL SISTEMA"
    echo "-----------------------------------"

    mostrar_recursos

    sleep 2

done
