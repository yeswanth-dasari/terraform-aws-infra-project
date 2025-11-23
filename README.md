# AWS Infrastructure Automation - Terraform (Modular)

![banner](/mnt/data/A_professional_digital_graphic_design_banner_featu.png)

## Overview
This repository demonstrates modular Terraform code to provision a reproducible AWS infrastructure suitable for deploying applications:
- VPC with public/private subnets
- Internet Gateway, NAT Gateway, Route Tables
- Security Groups
- EC2 instances (bastion + app servers) with user-data
- Application Load Balancer (ALB)
- S3 backend configuration example for remote state

**Features**
- Modular structure: `modules/vpc`, `modules/ec2`, `modules/alb`
- Environment separation via workspaces or folders (dev / stage / prod)
- Remote state example with S3 + DynamoDB (locking)
- Variables and outputs organized for reusability
- Tags and minimal security best practices

---
## Quickstart (local development - requires AWS CLI configured)
1. Initialize Terraform:
```bash
cd terraform
terraform init
```
2. Create a workspace or directory for an environment:
```bash
terraform workspace new dev
terraform workspace select dev
```
3. Plan and apply:
```bash
terraform plan -var-file=envs/dev.tfvars
terraform apply -var-file=envs/dev.tfvars
```

> **Caution:** This will create AWS resources that may incur charges. Destroy with `terraform destroy -var-file=envs/dev.tfvars` when done.

---
## Structure
```
terraform-aws-infra-project/
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── backend.tf.example
│   ├── providers.tf
│   ├── envs/
│   └── modules/
└── README.md
```

## Notes
- Replace S3 bucket & DynamoDB table names in backend configuration before enabling remote state.
- Use IAM roles and least privilege for automation (CI/CD) accounts.
