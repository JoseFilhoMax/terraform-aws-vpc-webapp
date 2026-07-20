terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Recommended: remote state instead of local
  # backend "s3" {
  #   bucket         = "my-terraform-state-bucket"
  #   key            = "webapp/dev/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "terraform-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source             = "../../modules/vpc"
  name               = "${var.project}-${var.environment}"
  cidr_block         = "10.0.0.0/16"
  azs                = var.azs
  single_nat_gateway = true
  tags               = local.tags
}

module "webapp" {
  source              = "../../modules/webapp"
  name                = "${var.project}-${var.environment}"
  vpc_id              = module.vpc.vpc_id
  public_subnet_ids   = module.vpc.public_subnet_ids
  private_subnet_ids  = module.vpc.private_subnet_ids
  ami_id              = var.ami_id
  instance_type       = "t3.micro"
  min_size            = 2
  max_size            = 4
  desired_capacity    = 2
  tags                = local.tags
}

locals {
  tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}
