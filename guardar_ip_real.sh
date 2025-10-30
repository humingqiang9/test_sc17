#!/bin/bash

# Script para simular la obtención de una IP pública desde Terraform 
# y guardarla en un archivo con nombre aleatorio

# Simular la obtención de una IP pública (en un entorno real con Terraform,
# esto vendría de una salida de Terraform como: terraform output -raw public_ip)
IP_PUBLICA=$(curl -s ifconfig.me)

# Si no se puede obtener la IP real, usar una IP simulada
if [ -z "$IP_PUBLICA" ] || [ "$IP_PUBLICA" = "" ]; then
    IP_PUBLICA="203.0.113.1"  # IP reservada para documentación
fi

# Generar un nombre de archivo aleatorio
NOMBRE_ARCHIVO="ip_publica_$(date +%s)_$(openssl rand -hex 8).txt"

# Guardar la IP pública en el archivo con nombre aleatorio
echo "$IP_PUBLICA" > "$NOMBRE_ARCHIVO"

echo "La IP pública $IP_PUBLICA se ha guardado en el archivo: $NOMBRE_ARCHIVO"

# Mostrar el contenido del archivo
cat "$NOMBRE_ARCHIVO"