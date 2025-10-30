#!/bin/bash

# Script que muestra cómo se implementaría la funcionalidad si Terraform estuviera instalado

echo "Este script muestra cómo se implementaría la funcionalidad si Terraform estuviera instalado."

# Verificar si Terraform está instalado
if ! command -v terraform &> /dev/null; then
    echo "Terraform no está instalado en este sistema."
    echo "Instale Terraform para ejecutar los comandos reales de Terraform."
    echo ""
    echo "Para instalar Terraform en Ubuntu/Debian:"
    echo "wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg"
    echo "echo \"deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main\" | sudo tee /etc/apt/sources.list.d/hashicorp.list"
    echo "sudo apt update && sudo apt install terraform"
    echo ""
    echo "Para instalar Terraform en CentOS/RHEL/Fedora:"
    echo "sudo yum install -y yum-utils"
    echo "sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo"
    echo "sudo yum -y install terraform"
    echo ""
    echo "Simulando la funcionalidad..."
    
    # Simular la obtención de una IP pública
    IP_PUBLICA=$(curl -s ifconfig.me)
    
    # Si no se puede obtener la IP real, usar una IP simulada
    if [ -z "$IP_PUBLICA" ] || [ "$IP_PUBLICA" = "" ]; then
        IP_PUBLICA="203.0.113.1"  # IP reservada para documentación
    fi
    
    # Generar un nombre de archivo aleatorio
    NOMBRE_ARCHIVO="ip_publica_$(date +%s)_$(openssl rand -hex 8).txt"
    
    # Guardar la IP pública en el archivo con nombre aleatorio
    echo "$IP_PUBLICA" > "$NOMBRE_ARCHIVO"
    
    echo "La IP pública simulada $IP_PUBLICA se ha guardado en el archivo: $NOMBRE_ARCHIVO"
    
    # Mostrar el contenido del archivo
    cat "$NOMBRE_ARCHIVO"
    
    echo ""
    echo "En un entorno con Terraform instalado, los pasos serían:"
    echo "1. terraform init"
    echo "2. terraform apply -var='public_ip_address=203.0.113.1' -auto-approve"
    echo "3. IP_PUBLICA=\$(terraform output -raw public_ip)"
    echo "4. NOMBRE_ARCHIVO=\"ip_publica_\$(date +%s)_\$(openssl rand -hex 8).txt\""
    echo "5. echo \"\$IP_PUBLICA\" > \"\$NOMBRE_ARCHIVO\""
else
    echo "Terraform está instalado. Ejecutando los comandos de Terraform..."
    
    # Inicializar Terraform
    terraform init
    
    # Aplicar la configuración de Terraform con una variable simulando la IP pública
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
fi