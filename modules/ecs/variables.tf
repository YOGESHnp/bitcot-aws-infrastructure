variable "project_name" {
  type = string
}

variable "aws_region" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "ecr_repository_url" {
  type = string
}

variable "get_tasks_function_arn" {
  type = string
}

variable "create_task_function_arn" {
  type = string
}

variable "get_tasks_function_name" {
  type = string
}

variable "create_task_function_name" {
  type = string
}

variable "desired_count" {
  description = "Number of ECS tasks to run (set to 0 to pause compute billing anytime)"
  type        = number
  default     = 0
}
