output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "List of Public Subnet IDs (Tier 1)"
  value       = [aws_subnet.public.id, aws_subnet.public_2.id]
}

output "private_app_subnet_ids" {
  description = "List of Private App Subnet IDs (Tier 2)"
  value       = [aws_subnet.private.id, aws_subnet.private_app_2.id]
}

output "private_db_subnet_ids" {
  description = "List of Private DB Subnet IDs (Tier 3)"
  value       = [aws_subnet.private_db_1.id, aws_subnet.private_db_2.id]
}
