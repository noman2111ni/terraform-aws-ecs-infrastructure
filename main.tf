terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.0"
}
provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "git::https://github.com/noman2111ni/vpc_module.git"

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  availability_zones  = var.availability_zones
  project_name        = var.project_name
}

module "ecr" {
  source = "git::https://github.com/noman2111ni/module_aws_ecr.git"

  repository_name      = var.repository_name
  image_tag_mutability = "MUTABLE"
  scan_on_push         = true
  project_name         = var.project_name
}

module "ecs" {
  source = "git::https://github.com/noman2111ni/module-ECS.git"

  project_name    = var.project_name
  vpc_id          = module.vpc.vpc_id
  subnet_ids      = module.vpc.public_subnet_ids
  container_image = module.ecr.repository_url
  container_port  = var.container_port
  desired_count   = var.desired_count
  aws_region      = var.aws_region
}
