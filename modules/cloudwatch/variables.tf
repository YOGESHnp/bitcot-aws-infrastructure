variable "project_name" {
  type = string
}

variable "get_tasks_function_name" {
  type = string
}

variable "create_task_function_name" {
  type = string
}

variable "ecs_cluster_name" {
  type = string
}

variable "ecs_service_name" {
  type = string
}

variable "rds_instance_id" {
  type = string
}

variable "alert_email" {
  description = "Email address for CloudWatch SNS alarm notifications"
  type        = string
}
