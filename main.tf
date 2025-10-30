# Configuración de Terraform para definir una salida de IP pública

output "public_ip" {
  value = var.public_ip_address
  description = "Dirección IP pública"
}

variable "public_ip_address" {
  type        = string
  description = "La dirección IP pública a mostrar"
  default     = "1.2.3.4"  # Valor por defecto para pruebas
}