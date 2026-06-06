variable "create_dns_record" {
  description = "Habilita ou não a criação do registro Route 53. Permite usar a solução sem domínio."
  type        = bool
  default     = false
}

variable "hosted_zone_id" {
  description = "ID da Hosted Zone no Route 53 (obrigatório se create_dns_record = true)."
  type        = string
  default     = ""
}

variable "record_name" {
  description = "Nome do registro DNS, ex: www.exemplo.com (obrigatório se create_dns_record = true)."
  type        = string
  default     = ""
}

variable "alb_dns_name" {
  description = "Nome DNS do ALB para o qual o registro ALIAS apontará."
  type        = string
}

variable "alb_zone_id" {
  description = "Zone ID do ALB."
  type        = string
}
