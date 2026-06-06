# =====================================================================
# Módulo: dns
# Cria (opcionalmente) um registro ALIAS A no Route 53 apontando o
# domínio para o Application Load Balancer. Controlado pela flag
# create_dns_record, permitindo provisionar a stack sem um domínio.
# =====================================================================

resource "aws_route53_record" "this" {
  count   = var.create_dns_record ? 1 : 0
  zone_id = var.hosted_zone_id
  name    = var.record_name
  type    = "A"

  alias {
    name                   = var.alb_dns_name
    zone_id                = var.alb_zone_id
    evaluate_target_health = true
  }
}
