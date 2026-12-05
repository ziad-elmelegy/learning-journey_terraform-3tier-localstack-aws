output "web_server_id" {
  description = "ID of the Public Web Tier EC2 instance"
  value       = aws_instance.web_server.id
}

output "web_server_public_ip" {
  description = "Public IP of the Public Web Tier EC2 instance"
  value       = aws_instance.web_server.public_ip
}

output "app_server_ids" {
  description = "IDs of the Application Tier EC2 instances"
  value       = aws_instance.app_server[*].id
}

output "app_server_private_ips" {
  description = "Private IPs of the Application Tier EC2 instances"
  value       = aws_instance.app_server[*].private_ip
}

output "db_server_id" {
  description = "ID of the Database Tier EC2 instance"
  value       = aws_instance.db_server.id
}

output "db_server_private_ip" {
  description = "Private IP of the Database Tier EC2 instance"
  value       = aws_instance.db_server.private_ip
}