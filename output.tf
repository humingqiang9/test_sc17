output "public_ip" {
  description = "IP pública del recurso creado"
  value       = aws_eip.example.public_ip
}
