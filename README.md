# Terraform AWS VPC + Web App Modules

[![Terraform Plan](https://github.com/JoseFilhoMax/terraform-aws-vpc-webapp/actions/workflows/terraform.yml/badge.svg)](https://github.com/JoseFilhoMax/terraform-aws-vpc-webapp/actions/workflows/terraform.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Reusable, composable **Terraform modules** for a standard AWS web app landing zone: a VPC with public/private subnets across multiple AZs, and a load-balanced, auto-scaling web tier. Built to be forked and dropped into a real environment, not a toy single-file example.

![Architecture](docs/architecture.png)

## What's inside

- **`modules/vpc`** — VPC, Internet Gateway, public + private subnets per AZ, NAT gateway(s) (single shared or one-per-AZ), route tables.
- **`modules/webapp`** — Application Load Balancer, target group with health checks, security groups (ALB → app only), launch template, and an Auto Scaling Group with a CPU-based target-tracking policy.
- **`environments/dev`** — a working root module wiring both together, ready to `terraform plan`.
- **CI** — GitHub Actions runs `terraform fmt -check` and `terraform validate` on every PR.

## Why modular

Most Terraform tutorials give you one giant `main.tf`. Real infra teams split by concern so the VPC can be reused across a webapp, a data pipeline, or an internal tool without copy-pasting network code. That's the structure here.

## Usage

```bash
cd environments/dev
cp example.tfvars terraform.tfvars   # fill in your AMI id / region
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

Enable the S3 backend block in `main.tf` for real remote state + locking before using this against a shared environment.

## Module inputs (high level)

| Module | Key inputs | Key outputs |
|---|---|---|
| `vpc` | `cidr_block`, `azs`, `single_nat_gateway` | `vpc_id`, `public_subnet_ids`, `private_subnet_ids` |
| `webapp` | `vpc_id`, subnet ids, `ami_id`, `min/max/desired_size` | `alb_dns_name`, `asg_name` |

## Notes

- Costs money if applied — this provisions real AWS resources (ALB, NAT Gateway, EC2). Review `terraform plan` before `apply` and remember to `terraform destroy` demo environments.
- Swap the EC2 + ASG web tier for ECS/EKS by replacing `modules/webapp` internals; the VPC module stays the same.

## License

MIT — see [LICENSE](LICENSE). Contributions welcome, see [CONTRIBUTING.md](CONTRIBUTING.md).
