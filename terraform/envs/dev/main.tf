terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source         = "../../modules/vpc"
  name           = var.env_name
  vpc_cidr       = var.vpc_cidr
  public_subnets = var.public_subnets
}

module "iam" {
  source = "../../modules/iam"
  name   = var.env_name
}

module "ec2" {
  source = "../../modules/ec2"

  name                  = var.env_name
  vpc_id                = module.vpc.vpc_id
  subnet_id             = module.vpc.public_subnet_ids[0]
  ami_id                = var.ami_id
  instance_type         = var.instance_type
  instance_profile_name = module.iam.instance_profile_name

  enable_http        = var.enable_http
  allowed_http_cidrs = var.allowed_http_cidrs
}
