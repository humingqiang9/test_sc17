# Variáveis em Terraform para entrada de usuário

# Variável para nome do projeto
variable "project_name" {
  description = "Nome do projeto"
  type        = string
  default     = "meu-projeto"
}

# Variável para região
variable "region" {
  description = "Região para implantação dos recursos"
  type        = string
  default     = "us-east-1"
}

# Variável para tipo de instância
variable "instance_type" {
  description = "Tipo de instância a ser criada"
  type        = string
  default     = "t2.micro"
}

# Variável para chave SSH
variable "ssh_key_name" {
  description = "Nome da chave SSH para acesso às instâncias"
  type        = string
}

# Variável para ambiente
variable "environment" {
  description = "Ambiente de implantação (dev, staging, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "O ambiente deve ser 'dev', 'staging' ou 'prod'."
  }
}

# Variável booleana para ativar recursos
variable "enable_monitoring" {
  description = "Ativar recursos de monitoramento"
  type        = bool
  default     = true
}

# Variável para número de instâncias
variable "instance_count" {
  description = "Número de instâncias a serem criadas"
  type        = number
  default     = 1
}

# Variável para tags
variable "tags" {
  description = "Tags a serem aplicadas aos recursos"
  type        = map(string)
  default = {
    Owner = "team-xyz"
    Project = "terraform-demo"
  }
}