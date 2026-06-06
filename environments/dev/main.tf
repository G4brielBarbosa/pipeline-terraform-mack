# =====================================================================
# Composição raiz (ambiente dev)
# Orquestra os módulos reutilizáveis para montar a topologia completa:
# Route 53 (opcional) -> ALB -> Auto Scaling Group de EC2 em 2 AZs.
# =====================================================================

locals {
  common_tags = {
    Project = var.project_name
  }
}

# Camada de rede: VPC + sub-redes públicas em 2 AZs
module "networking" {
  source = "../../modules/networking"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  availability_zones  = var.availability_zones
  public_subnet_cidrs = var.public_subnet_cidrs
  tags                = local.common_tags
}

# Camada de segurança: security groups do ALB e das EC2
module "security" {
  source = "../../modules/security"

  project_name = var.project_name
  vpc_id       = module.networking.vpc_id
  app_port     = 80
  tags         = local.common_tags
}

# Camada de computação: ALB + ASG + política de escala por CPU
module "compute" {
  source = "../../modules/compute"

  project_name          = var.project_name
  vpc_id                = module.networking.vpc_id
  public_subnet_ids     = module.networking.public_subnet_ids
  alb_security_group_id = module.security.alb_security_group_id
  ec2_security_group_id = module.security.ec2_security_group_id

  instance_type        = var.instance_type
  ami_id               = var.ami_id
  key_name             = var.key_name
  app_port             = 80
  asg_min_size         = var.asg_min_size
  asg_max_size         = var.asg_max_size
  asg_desired_capacity = var.asg_desired_capacity
  cpu_target_value     = var.cpu_target_value

  # Provisionamento inicial das instâncias
  user_data = file("${path.module}/user_data.sh")

  tags = local.common_tags
}

# Camada de DNS: registro Route 53 (opcional)
module "dns" {
  source = "../../modules/dns"

  create_dns_record = var.create_dns_record
  hosted_zone_id    = var.hosted_zone_id
  record_name       = var.record_name
  alb_dns_name      = module.compute.alb_dns_name
  alb_zone_id       = module.compute.alb_zone_id
}
