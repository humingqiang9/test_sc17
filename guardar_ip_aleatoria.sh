#!/bin/bash

# Script para inicializar Terraform, obtener la IP pública y guardarla en un archivo con nombre aleatorio

# Inicializar Terraform
terraform init

# Aplicar la configuración de Terraform con una variable simulando la IP pública
# En un entorno real, esta IP sería el resultado de un recurso como una instancia EC2, un Load Balancer, etc.
terraform apply -var="public_ip_address=$(curl -s ifconfig.me)" -auto-approve

# Obtener el valor de la salida de Terraform
IP_PUBLICA=$(terraform output -raw public_ip)

# Generar un nombre de archivo aleatorio
NOMBRE_ARCHIVO="ip_publica_$(date +%s)_$(openssl rand -hex 8).txt"

# Guardar la IP pública en el archivo con nombre aleatorio
echo "$IP_PUBLICA" > "$NOMBRE_ARCHIVO"

echo "La IP pública $IP_PUBLICA se ha guardado en el archivo: $NOMBRE_ARCHIVO"

# Mostrar el contenido del archivo
cat "$NOMBRE_ARCHIVO"