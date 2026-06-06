# =====================================================================
# Módulo: security
# Define dois security groups:
#  - ALB SG: aceita tráfego HTTP/HTTPS da internet
#  - EC2 SG: aceita tráfego apenas vindo do ALB (princípio do menor
#            privilégio), nunca diretamente da internet.
# =====================================================================

# Security Group do Application Load Balancer
resource "aws_security_group" "alb" {
  name        = "${var.project_name}-alb-sg"
  description = "Permite trafego HTTP/HTTPS de entrada para o ALB"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = var.ingress_cidr_blocks
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = var.ingress_cidr_blocks
  }

  egress {
    description = "Saida liberada"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-alb-sg"
  })
}

# Security Group das instâncias EC2
# Só aceita tráfego na porta da aplicação vindo do SG do ALB.
resource "aws_security_group" "ec2" {
  name        = "${var.project_name}-ec2-sg"
  description = "Permite trafego apenas a partir do ALB"
  vpc_id      = var.vpc_id

  ingress {
    description     = "Trafego da aplicacao vindo somente do ALB"
    from_port       = var.app_port
    to_port         = var.app_port
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    description = "Saida liberada (atualizacoes, repositorios, etc.)"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-ec2-sg"
  })
}
