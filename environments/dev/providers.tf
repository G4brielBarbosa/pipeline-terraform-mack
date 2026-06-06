# =====================================================================
# Configuração de provider e versões
# =====================================================================

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # ---------------------------------------------------------------------
  # Backend remoto (recomendado em equipe — state compartilhado).
  # Descomente e ajuste após criar o bucket S3 e a tabela DynamoDB.
  # Mantém o "state" centralizado e com lock para evitar conflitos.
  # ---------------------------------------------------------------------
  # backend "s3" {
  #   bucket         = "meu-bucket-tfstate-iac"
  #   key            = "ha-webapp/dev/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "terraform-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project   = var.project_name
      ManagedBy = "Terraform"
      Env       = "dev"
    }
  }
}
