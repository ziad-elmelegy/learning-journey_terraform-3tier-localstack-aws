terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region     = "us-east-1"
  access_key = "test"
  secret_key = "test"

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  s3_use_path_style = true
  endpoints {
    s3          = "http://localhost:4566"
    ec2         = "http://localhost:4566"
    rds         = "http://localhost:4566"
    elbv2       = "http://localhost:4566"
    autoscaling = "http://localhost:4566"
    iam         = "http://localhost:4566"
  }
}

module "storage" {
  source = "./modules/storage"

  bucket_name = var.bucket_name
  common_tags = merge(
    var.common_tags,
    {
      Environment = var.environment
    }
  )
}

module "network" {
  source                    = "./modules/network"
  vpc_name                  = var.vpc_name
  vpc_cidr                  = var.vpc_cidr
  public_subnet_cidr        = var.public_subnet_cidr
  public_subnet_2_cidr      = var.public_subnet_2_cidr
  private_subnet_cidr       = var.private_subnet_cidr
  private_app_subnet_2_cidr = var.private_app_subnet_2_cidr
  private_db_subnet_1_cidr  = var.private_db_subnet_1_cidr
  private_db_subnet_2_cidr  = var.private_db_subnet_2_cidr
  common_tags = merge(
    var.common_tags,
    {
      Environment = var.environment
    }
  )
}

module "security" {
  source   = "./modules/security"
  vpc_id   = module.network.vpc_id
  vpc_name = var.vpc_name
  common_tags = merge(
    var.common_tags,
    {
      Environment = var.environment
    }
  )
}

module "compute" {
  source                 = "./modules/compute"
  vpc_id                 = module.network.vpc_id
  vpc_name               = var.vpc_name
  public_subnet_ids      = module.network.public_subnet_ids
  private_app_subnet_ids = module.network.private_app_subnet_ids
  private_db_subnet_ids  = module.network.private_db_subnet_ids
  alb_sg_id              = module.security.alb_sg_id
  app_sg_id              = module.security.app_sg_id
  db_sg_id               = module.security.db_sg_id
  common_tags = merge(
    var.common_tags,
    {
      Environment = var.environment
    }
  )
}