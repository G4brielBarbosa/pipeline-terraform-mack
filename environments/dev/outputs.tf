output "application_url" {
  description = "URL para acessar a aplicação. Usa o domínio se configurado, senão o DNS do ALB."
  value = var.create_dns_record && var.record_name != "" ? "http://${var.record_name}" : "http://${module.compute.alb_dns_name}"
}

output "alb_dns_name" {
  description = "Nome DNS do Application Load Balancer."
  value       = module.compute.alb_dns_name
}

output "vpc_id" {
  description = "ID da VPC."
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "IDs das sub-redes públicas."
  value       = module.networking.public_subnet_ids
}

output "autoscaling_group_name" {
  description = "Nome do Auto Scaling Group."
  value       = module.compute.autoscaling_group_name
}

output "ami_in_use" {
  description = "AMI utilizada nas instâncias."
  value       = module.compute.resolved_ami_id
}
