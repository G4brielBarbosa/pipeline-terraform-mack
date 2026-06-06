output "record_fqdn" {
  description = "FQDN do registro criado (vazio se create_dns_record = false)."
  value       = var.create_dns_record ? aws_route53_record.this[0].fqdn : ""
}
