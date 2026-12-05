variable "vpc_id" {
  description = "ID of the VPC where security groups will be created"
  type        = string
}

variable "vpc_name" {
  description = "Prefix name for security groups"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH into public instances"
  type        = string
  default     = "0.0.0.0/0"
}

variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)
}