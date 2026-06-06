git # Infraestrutura como Código – Aplicação Web Alta Disponibilidade (AWS)

Solução de **Infrastructure as Code (IaC)** em **Terraform** que provisiona, na AWS,
uma aplicação web altamente disponível e elástica distribuída entre **duas
Availability Zones**, conforme a topologia proposta no trabalho de IAC.

## Topologia provisionada

```
                 Usuários (Internet)
                        |
                  [ Route 53 ]   (opcional)
                        |
              [ Application Load Balancer ]      (sub-redes públicas, 2 AZs)
                  /                  \
         AZ-a Public Subnet     AZ-b Public Subnet
            [ EC2 ]                 [ EC2 ]
               \                     /
                \___ Auto Scaling __/
                 (escala por CPU média)
```

## Estrutura do projeto

```
terraform-aws-ha-webapp/
├── modules/
│   ├── networking/   # VPC, Internet Gateway, sub-redes públicas, rotas
│   ├── security/     # Security groups do ALB e das EC2
│   ├── compute/      # ALB, Target Group, Launch Template, ASG, escala
│   └── dns/          # Registro Route 53 (opcional)
└── environments/
    └── dev/          # Composição raiz que orquestra os módulos
        ├── main.tf
        ├── variables.tf
        ├── outputs.tf
        ├── providers.tf
        ├── user_data.sh
        └── terraform.tfvars.example
```

A separação em **módulos reutilizáveis e parametrizáveis** permite reaproveitar
cada camada em outros ambientes (dev, staging, prod) apenas variando os valores
de entrada.

## Pré-requisitos

- Terraform >= 1.5.0
- Conta AWS e credenciais configuradas (`aws configure` ou variáveis de ambiente)
- Permissões para criar VPC, EC2, ELB, Auto Scaling e (se usar DNS) Route 53

## Como executar

```bash
cd environments/dev
cp terraform.tfvars.example terraform.tfvars   # ajuste os valores
terraform init      # baixa o provider e inicializa o backend
terraform validate  # valida a sintaxe
terraform plan      # mostra o que será criado
terraform apply     # provisiona a infraestrutura
```

Ao final, o output `application_url` mostra o endereço para acessar a aplicação.

Para destruir tudo: `terraform destroy`.

## Principais variáveis

| Variável | Padrão | Descrição |
|----------|--------|-----------|
| `aws_region` | `us-east-1` | Região AWS |
| `availability_zones` | 2 AZs | Zonas de disponibilidade (mín. 2) |
| `instance_type` | `t3.micro` | Tipo da instância EC2 |
| `asg_min_size` / `asg_max_size` | `2` / `4` | Limites do Auto Scaling |
| `cpu_target_value` | `80` | Alvo de CPU média (%) para escalar |
| `create_dns_record` | `false` | Habilita o registro Route 53 |
| `hosted_zone_id` / `record_name` | — | Zona e domínio (se DNS ativo) |

## Provisionamento inicial (bootstrap)

O arquivo `user_data.sh` é injetado no **Launch Template** e executado no boot de
cada instância (via cloud-init), instalando o **Nginx** e publicando uma página
que mostra o *Instance ID* e a *AZ* — facilitando demonstrar o balanceamento.

> **Alternativa:** para configurações mais complexas, o mesmo provisionamento
> poderia ser feito com ferramentas de configuração (Ansible) ou com uma AMD
> pré-construída via Packer (*golden image*). Aqui optou-se por `user_data` por
> simplicidade e por manter todo o ciclo dentro do Terraform.

## Estado (state)

Por padrão o state é local. Para trabalho em equipe, recomenda-se o **backend
remoto S3 + DynamoDB** (bloco comentado em `providers.tf`), que centraliza o
state e adiciona *lock* para evitar conflitos entre os membros do trio.
