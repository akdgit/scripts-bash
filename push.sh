#!/bin/bash

# Si no se pasó un mensaje, pedirlo
if [ $# -eq 0 ]; then
    read -p "Ingrese el mensaje del commit: " MENSAJE
else
    MENSAJE="$*"
fi

echo "==============================="
echo "Git Push Automático"
echo "==============================="

git add .

git commit -m "$MENSAJE"

# Si no hubo cambios para confirmar, terminar
if [ $? -ne 0 ]; then
    echo "No hay cambios para subir o ocurrió un error."
    exit 1
fi

git push -u origin main

if [ $? -eq 0 ]; then
    echo "✅ Push realizado correctamente."
else
    echo "❌ Ocurrió un error durante el push."
fi
