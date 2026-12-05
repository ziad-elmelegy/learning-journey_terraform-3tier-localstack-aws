variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)
}

variable "azs" {
  description = "List of Availability Zones for Multi-AZ deployment"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

# Tier 1: Public Subnets (ALB / Web)
variable "public_subnet_cidr" {
  description = "CIDR block for Public Subnet 1 (AZ1)"
  type        = string
}

variable "public_subnet_2_cidr" {
  description = "CIDR block for Public Subnet 2 (AZ2)"
  type        = string
}

# Tier 2: Private App Subnets (Application Servers)
variable "private_subnet_cidr" {
  description = "CIDR block for Private App Subnet 1 (AZ1)"
  type        = string
}

variable "private_app_subnet_2_cidr" {
  description = "CIDR block for Private App Subnet 2 (AZ2)"
  type        = string
}

# Tier 3: Private DB Subnets (Database Layer)
variable "private_db_subnet_1_cidr" {
  description = "CIDR block for Private DB Subnet 1 (AZ1)"
  type        = string
}

variable "private_db_subnet_2_cidr" {
  description = "CIDR block for Private DB Subnet 2 (AZ2)"
  type        = string
}