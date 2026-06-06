output "alb_security_group_id" {
  description = "ID do security group do Application Load Balancer."
  value       = aws_security_group.alb.id
}

output "ec2_security_group_id" {
  description = "ID do security group das instâncias EC2."
  value       = aws_security_group.ec2.id
}
