variable "project_name" {
  description = "Prefixo de nomeação dos recursos de segurança."
  type        = string
}

variable "vpc_id" {
  description = "ID da VPC onde os security groups serão criados."
  type        = string
}

variable "ingress_cidr_blocks" {
  description = "Blocos CIDR autorizados a acessar o Load Balancer (HTTP/HTTPS)."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "app_port" {
  description = "Porta em que a aplicação web escuta nas instâncias EC2."
  type        = number
  default     = 80
}

variable "tags" {
  description = "Tags comuns aplicadas a todos os recursos."
  type        = map(string)
  default     = {}
}
