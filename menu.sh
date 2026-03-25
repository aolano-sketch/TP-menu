#!/bin/bash

export FILENAME="registro_alumnos"

echo "MENU"

echo "1) Crear entorno"
echo "2) Correr proceso"
echo "3) Listar alumnos"
echo "4) Mostrar las 10 notas mas altas"
echo "5) Buscar alumno"
echo "6) Salir"

read -p "Elige una opcion (1-6): " opcion

case $opcion in
    1)
    mkdir -p ~/EPNro1/
    mkdir -p ~/EPNro1/entrada
    mkdir -p ~/EPNro1/salida
    mkdir -p ~/EPNro1/procesado
    echo "Entorno creado"
    ;;

    2)
    # Asegurar que los directorios existen
    mkdir -p ~/EPNro1/
    mkdir -p ~/EPNro1/entrada
    mkdir -p ~/EPNro1/salida
    mkdir -p ~/EPNro1/procesado

    # Crear el archivo vacío con nombre fijo
    touch ~/EPNro1/salida/FILENAME.txt

    # Crear el script consolidar.sh
    cat > ~/EPNro1/consolidar.sh << 'EOF'

#!/bin/bash

for archivo in ~/EPNro1/entrada/*; do
    if [ -f "$archivo" ]; then
        cat "$archivo" >> ~/EPNro1/salida/FILENAME.txt
        mv "$archivo" ~/EPNro1/procesado/
    fi
done
EOF

    chmod +x ~/EPNro1/consolidar.sh
    ~/EPNro1/consolidar.sh
    echo "Archivos procesados (si habia)."
    ;;

    3)
    ruta=~/EPNro1/salida/FILENAME.txt

    if [ -f "$ruta" ]; then
        echo "LISTA DE ALUMNOS"
        sort -n "$ruta"
    else
        echo "El archivo no existe"
    fi
    ;;

    4)
    if [ -f ~/EPNro1/salida/FILENAME.txt ]; then
        echo "LAS 10 NOTAS MAS ALTAS"
        sort -k5 -nr ~/EPNro1/salida/FILENAME.txt | head -n 10
    else
        echo "No existe el archivo"
    fi
    ;;

    5)
    read -p "Ingrese padrón: " padron

    if [ -f ~/EPNro1/salida/FILENAME.txt ]; then
        grep "^$padron" ~/EPNro1/salida/FILENAME.txt
    else
        echo "El valor ingresado no pertenece a la lista"
    fi
    ;;
    6)
    pkill -f consolidar.sh
    echo "menú cerrado"
    ;;
    *)
    echo "Opción inválida"
    ;;
esac
