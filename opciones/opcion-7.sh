
#!/bin/bash

generar_reporte() (
    umask 077

    FECHA=$(date +"%Y-%m-%d_%H-%M-%S")
    ARCHIVO="$BASE/reportes/reporte_auditoria_$FECHA.txt"

    mkdir -p "$BASE/reportes" || exit 1

    {
        echo "................................................"
        echo "          REPORTE DE AUDITORÍA DEL SISTEMA"
        echo "................................................"
        echo "Fecha: $(date)"
        echo "Usuario: $USER"
        echo "Equipo: $(hostname)"
        echo ""

        echo "............. USUARIOS CONECTADOS .............."
        detect_usr_conected 2>&1 || echo "No se pudo consultar esta sección."
        echo ""

        echo "............. CONEXIONES REGISTRADAS ..........."
        detectar_Conexiones 2>&1 || echo "No se pudo consultar esta sección."
        echo ""

        echo "............. USUARIOS REALES .................."
        usuarios_reales 2>&1 || echo "No se pudo consultar esta sección."
        echo ""

        echo "............. RECURSOS DEL SISTEMA ............."
        mostrar_recursos 2>&1 || echo "No se pudo consultar esta sección."
        echo ""

        echo "............. ESPACIO EN DIRECTORIOS .........."
        calcular_Espacio 2>&1 || echo "No se pudo consultar esta sección."
        echo ""

        echo "............. HISTORIAL DE VIGILANCIA ........."

        if [ -s "$BASE/logs/eventos.txt" ]; then
            cat "$BASE/logs/eventos.txt"
        else
            echo "No hay eventos registrados."
        fi

        echo ""
        echo "................................................"
        echo "                FIN DEL REPORTE"
        echo "................................................"

    } > "$ARCHIVO"

    echo "................................................"
    echo "Reporte generado correctamente"
    echo "Archivo: $ARCHIVO"
    echo "................................................"
)

