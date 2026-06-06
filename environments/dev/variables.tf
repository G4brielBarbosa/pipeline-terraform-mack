variable "aws_region" {
  description = "Região AWS onde a infraestrutura será provisionada."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefixo de nomeação usado em todos os recursos."
  type        = string
  default     = "iac-webapp"
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability Zones (mínimo 2 para HA)."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "public_subnet_cidrs" {
  description = "CIDRs das sub-redes públicas (um por AZ)."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "instance_type" {
  description = "Tipo da instância EC2."
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI a usar. Vazio = Amazon Linux 2023 mais recente."
  type        = string
  default     = ""
}

variable "key_name" {
  description = "Par de chaves SSH (opcional)."
  type        = string
  default     = ""
}

# ---- Auto Scaling ----
variable "asg_min_size" {
  type    = number
  default = 2
}

variable "asg_max_size" {
  type    = number
  default = 4
}

variable "asg_desired_capacity" {
  type    = number
  default = 2
}

variable "cpu_target_value" {
  description = "Alvo de CPU média (%) para a escala automática."
  type        = number
  default     = 80
}

# ---- Route 53 (opcional) ----
variable "create_dns_record" {
  description = "Se true, cria registro no Route 53 apontando para o ALB."
  type        = bool
  default     = false
}

variable "hosted_zone_id" {
  description = "Hosted Zone ID (necessário se create_dns_record = true)."
  type        = string
  default     = ""
}

variable "record_name" {
  description = "Domínio do registro, ex: www.exemplo.com."
  type        = string
  default     = ""
}
