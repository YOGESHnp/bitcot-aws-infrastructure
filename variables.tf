variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
}

variable "project_name" {
  description = "Project prefix for naming AWS resources"
  type        = string
}

variable "github_username" {
  description = "GitHub username or organization that owns the repositories"
  type        = string
}

variable "app_repo_name" {
  description = "GitHub repository name for the GraphQL application"
  type        = string
}

variable "infra_repo_name" {
  description = "GitHub repository name for Terraform infrastructure"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
}

variable "db_name" {
  description = "Initial database name inside RDS"
  type        = string
}

variable "db_username" {
  description = "Master database username"
  type        = string
}

variable "db_password" {
  description = "Master database password"
  type        = string
  sensitive   = true
}

variable "alert_email" {
  description = "Email address for CloudWatch SNS alarm notifications"
  type        = string
}


