variable "vpc_id" {
  description = "VPC ID where compute resources will be deployed"
  type        = string
}

variable "vpc_name" {
  description = "Prefix name for compute resources"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the ALB"
  type        = list(string)
}

variable "private_app_subnet_ids" {
  description = "Private app subnet IDs for application servers"
  type        = list(string)
}

variable "private_db_subnet_ids" {
  description = "Private DB subnet IDs for database server"
  type        = list(string)
}

variable "alb_sg_id" {
  description = "Security group ID for the ALB"
  type        = string
}

variable "app_sg_id" {
  description = "Security group ID for application servers"
  type        = string
}

variable "db_sg_id" {
  description = "Security group ID for database server"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)
}