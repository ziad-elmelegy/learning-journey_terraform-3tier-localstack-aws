bucket_name = "ziad-devops-project"

environment = "dev"

common_tags = {
  Project   = "DevOps-Portfolio"
  ManagedBy = "Terraform"
}

vpc_name = "ziad-devops-vpc"
vpc_cidr = "10.0.0.0/16"

public_subnet_cidr  = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"

public_subnet_2_cidr      = "10.0.11.0/24"
private_app_subnet_2_cidr = "10.0.12.0/24"

private_db_subnet_1_cidr = "10.0.3.0/24"
private_db_subnet_2_cidr = "10.0.13.0/24"