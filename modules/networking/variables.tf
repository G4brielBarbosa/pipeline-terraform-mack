variable "project_name" {
  description = "Prefixo de nomeação usado em todos os recursos da rede."
  type        = string
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Lista de Availability Zones onde as sub-redes públicas serão criadas (mínimo 2 para alta disponibilidade)."
  type        = list(string)

  validation {
    condition     = length(var.availability_zones) >= 2
    error_message = "É necessário informar pelo menos 2 Availability Zones para garantir alta disponibilidade."
  }
}

variable "public_subnet_cidrs" {
  description = "Lista de blocos CIDR para as sub-redes públicas. Deve ter o mesmo tamanho de availability_zones."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "tags" {
  description = "Tags comuns aplicadas a todos os recursos."
  type        = map(string)
  default     = {}
}
