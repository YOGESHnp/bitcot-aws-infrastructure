variable "project_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "db_host" {
  type = string
}

variable "db_name" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "app_repo_path" {
  description = "Path to bitcot-graphql-app repository containing dist/lambdas/*.zip"
  type        = string
  default     = "../bitcot-graphql-app"
}
