variable "bucket_name" {
  description = "Name of the s3 bucket"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
}

variable "public_subnet_2_cidr" {
  description = "CIDR block for Public Subnet 2"
  type        = string
}

variable "private_app_subnet_2_cidr" {
  description = "CIDR block for Private App Subnet 2"
  type        = string
}

variable "private_db_subnet_1_cidr" {
  description = "CIDR block for Private DB Subnet 1"
  type        = string
}

variable "private_db_subnet_2_cidr" {
  description = "CIDR block for Private DB Subnet 2"
  type        = string
}