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
    # Asegurar que el directorio existe
    mkdir -p ~/EPNro1/
    mkdir -p ~/EPNro1/entrada
    mkdir -p ~/EPNro1/salida
    mkdir -p ~/EPNro1/procesado

    # Crear el script consolidar.sh (con su contenido)
    cat > ~/EPNro1/consolidar.sh << 'EOF'
#!/bin/bash

while true; do
    for archivo in ~/EPNro1/entrada/*; do
        if [ -f "$archivo" ]; then
            cat "$archivo" >> ~/EPNro1/salida/$FILENAME.txt
            mv "$archivo" ~/EPNro1/procesado/
        fi
    done
done
EOF

    chmod +x ~/EPNro1/consolidar.sh
    ~/EPNro1/consolidar.sh &
    echo "opcion 2 ejecutada."
    ;;
    3)

ruta=~/EPNro1/salida/$FILENAME.txt

if [ -f "$ruta" ]; then
    echo "LISTA DE ALUMNOS"
    sort -n "$ruta"

else
    echo "No existe el archivo"
fi
    ;;
    4)

if [ -f ~/EPNro1/salida/$FILENAME.txt ]; then
    sort -k5 -nr ~/EPNro1/salida/$FILENAME.txt | head -n 10
else
    echo "No existe el archivo"
fi
    ;;
    5)

read -p "Ingrese padrón: " padron

if [ -f ~/EPNro1/salida/$FILENAME.txt ]; then
    grep "^$padron" ~/EPNro1/salida/$FILENAME.txt
else
    echo "No existe el archivo"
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
