# AWS ECS Infrastructure — Terraform

Complete AWS ECS infrastructure using reusable
Terraform modules for VPC, ECR, and ECS.

## Architecture

VPC + Subnets
↓
ECR Repository
↓
ECS Cluster + Service (Fargate)

## Modules Used

| Module | Source                                          |
| ------ | ----------------------------------------------- |
| VPC    | github.com/noman2111ni/terraform-aws-vpc-module |
| ECR    | github.com/noman2111ni/terraform-aws-ecr-module |
| ECS    | github.com/noman2111ni/terraform-aws-ecs-module |

## Usage

### Prerequisites

- Terraform installed
- AWS CLI configured
- AWS account with required permissions

### Deploy

```bash
terraform init
terraform plan
terraform apply
```

### Destroy

```bash
terraform destroy
```

## Inputs

| Name            | Description     | Default     |
| --------------- | --------------- | ----------- |
| aws_region      | AWS Region      | us-east-1   |
| project_name    | Project name    | my-ecs-app  |
| vpc_cidr        | VPC CIDR block  | 10.0.0.0/16 |
| repository_name | ECR repo name   | my-app      |
| container_port  | Container port  | 3000        |
| desired_count   | ECS tasks count | 1           |

## Outputs

| Name               | Description        |
| ------------------ | ------------------ |
| vpc_id             | VPC ID             |
| ecr_repository_url | ECR Repository URL |
| ecs_cluster_name   | ECS Cluster Name   |
| ecs_service_name   | ECS Service Name   |

## Author

Noman Shabeer — DevOps Engineer
