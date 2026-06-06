variable "project_name" {
  description = "Prefixo de nomeação dos recursos de computação."
  type        = string
}

variable "vpc_id" {
  description = "ID da VPC."
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs das sub-redes públicas onde o ALB e as EC2 serão distribuídos."
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "ID do security group do ALB."
  type        = string
}

variable "ec2_security_group_id" {
  description = "ID do security group das instâncias EC2."
  type        = string
}

variable "instance_type" {
  description = "Tipo da instância EC2."
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "ID da AMI a ser usada. Se vazio, o módulo busca a AMI mais recente do Amazon Linux 2023."
  type        = string
  default     = ""
}

variable "app_port" {
  description = "Porta da aplicação web."
  type        = number
  default     = 80
}

variable "key_name" {
  description = "Nome do par de chaves SSH (opcional). Vazio = sem chave."
  type        = string
  default     = ""
}

# ---- Parâmetros de Auto Scaling ----
variable "asg_min_size" {
  description = "Número mínimo de instâncias no Auto Scaling Group."
  type        = number
  default     = 2
}

variable "asg_max_size" {
  description = "Número máximo de instâncias no Auto Scaling Group."
  type        = number
  default     = 4
}

variable "asg_desired_capacity" {
  description = "Capacidade desejada inicial do Auto Scaling Group."
  type        = number
  default     = 2
}

variable "cpu_target_value" {
  description = "Valor-alvo médio de utilização de CPU (%) para a política de escala automática."
  type        = number
  default     = 80
}

variable "user_data" {
  description = "Script de provisionamento inicial (cloud-init) executado no boot da instância."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags comuns aplicadas a todos os recursos."
  type        = map(string)
  default     = {}
}
