variable "project_name" {
  description = "Project prefix for naming security groups"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where security groups will be created"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block allowed to access RDS on port 5432"
  type        = string
}
