# Implementación de Salida de IP Pública en Terraform

## Descripción

Este proyecto contiene una configuración de Terraform para definir una salida que muestre la IP pública y la guarde en un archivo con nombre aleatorio.

## Archivos

- `main.tf`: Configuración de Terraform que define la variable y la salida para la IP pública
- `guardar_ip_real.sh`: Script para simular la obtención de la IP pública y guardarla en un archivo con nombre aleatorio

## Configuración de Terraform

El archivo `main.tf` define:

- Una variable `public_ip_address` que representa la IP pública
- Una salida `public_ip` que expone esta IP

## Script de Ejecución

El script `guardar_ip_real.sh` realiza las siguientes operaciones:

1. Simula la obtención de una IP pública (en un entorno real con Terraform, esto vendría de una salida de Terraform)
2. Genera un nombre de archivo aleatorio
3. Guarda la IP pública en el archivo

## Nota Importante

Terraform no está instalado en este entorno, por lo que no se puede ejecutar la configuración de Terraform real. El script `guardar_ip_real.sh` simula la funcionalidad obteniendo la IP pública actual del sistema y guardándola en un archivo con nombre aleatorio.

## Para Ejecutar en un Entorno con Terraform

```bash
terraform init
terraform apply -var="public_ip_address=203.0.113.1" -auto-approve
IP_PUBLICA=$(terraform output -raw public_ip)
NOMBRE_ARCHIVO="ip_publica_$(date +%s)_$(openssl rand -hex 8).txt"
echo "$IP_PUBLICA" > "$NOMBRE_ARCHIVO"
```

## Resultado

En este entorno, el script `guardar_ip_real.sh` creó el archivo `ip_publica_1761846752_5a3f8f3db1c23f5d.txt` con la IP pública actual del sistema.