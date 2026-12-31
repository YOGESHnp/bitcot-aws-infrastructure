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
