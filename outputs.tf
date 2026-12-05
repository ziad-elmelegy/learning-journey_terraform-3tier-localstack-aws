output "bucket_name" {
  description = "Name of the created s3 bucket"
  value       = module.storage.bucket_name
}

output "bucket_arn" {
  description = "ARN of the created s3 bucket"
  value       = module.storage.bucket_arn
}

output "bucket_region" {
  description = "Region of the created s3 bucket"
  value       = module.storage.bucket_region
}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.network.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the created VPC"
  value       = module.network.vpc_cidr
}

output "public_subnet_ids" {
  description = "IDs of the public subnets (Tier 1)"
  value       = module.network.public_subnet_ids
}

output "private_app_subnet_ids" {
  description = "IDs of the private app subnets (Tier 2)"
  value       = module.network.private_app_subnet_ids
}

output "private_db_subnet_ids" {
  description = "IDs of the private DB subnets (Tier 3)"
  value       = module.network.private_db_subnet_ids
}

output "alb_sg_id" {
  description = "ID of the ALB security group (Tier 1)"
  value       = module.security.alb_sg_id
}

output "app_sg_id" {
  description = "ID of the App security group (Tier 2)"
  value       = module.security.app_sg_id
}

output "db_sg_id" {
  description = "ID of the Database security group (Tier 3)"
  value       = module.security.db_sg_id
}

output "web_server_public_ip" {
  description = "Public IP of the Web server (Tier 1)"
  value       = module.compute.web_server_public_ip
}

output "app_server_private_ips" {
  description = "Private IPs of the App servers (Tier 2)"
  value       = module.compute.app_server_private_ips
}

output "db_server_private_ip" {
  description = "Private IP of the DB server (Tier 3)"
  value       = module.compute.db_server_private_ip
}

