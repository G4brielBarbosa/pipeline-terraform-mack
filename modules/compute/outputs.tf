output "alb_dns_name" {
  description = "Nome DNS público do Application Load Balancer."
  value       = aws_lb.this.dns_name
}

output "alb_zone_id" {
  description = "Zone ID do ALB (usado para registros ALIAS no Route 53)."
  value       = aws_lb.this.zone_id
}

output "alb_arn" {
  description = "ARN do Application Load Balancer."
  value       = aws_lb.this.arn
}

output "target_group_arn" {
  description = "ARN do Target Group."
  value       = aws_lb_target_group.this.arn
}

output "autoscaling_group_name" {
  description = "Nome do Auto Scaling Group."
  value       = aws_autoscaling_group.this.name
}

output "resolved_ami_id" {
  description = "AMI efetivamente utilizada nas instâncias."
  value       = local.resolved_ami_id
}
