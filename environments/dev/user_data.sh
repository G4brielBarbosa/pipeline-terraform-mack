#!/bin/bash
# =====================================================================
# Provisionamento inicial (cloud-init / user_data)
# Instala e inicia um servidor web Nginx servindo uma página simples
# que identifica a instância e a AZ que está respondendo — útil para
# demonstrar o balanceamento entre as duas zonas de disponibilidade.
# =====================================================================
set -euxo pipefail

dnf update -y
dnf install -y nginx

# Coleta metadados da instância (IMDSv2)
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)

cat > /usr/share/nginx/html/index.html <<HTML
<!DOCTYPE html>
<html lang="pt-br">
<head><meta charset="utf-8"><title>IaC Web App</title></head>
<body style="font-family: sans-serif; text-align:center; padding-top:60px;">
  <h1>Aplicacao Web Alta Disponibilidade</h1>
  <p>Provisionada com Terraform (IaC)</p>
  <hr style="width:240px;">
  <p><strong>Instance ID:</strong> ${INSTANCE_ID}</p>
  <p><strong>Availability Zone:</strong> ${AZ}</p>
</body>
</html>
HTML

systemctl enable nginx
systemctl start nginx
