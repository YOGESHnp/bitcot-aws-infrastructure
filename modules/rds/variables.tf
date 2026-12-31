variable "project_name" {
  description = "Project prefix for naming RDS resources"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for the DB subnet group"
  type        = list(string)
}

variable "rds_security_group_id" {
  description = "Security group ID attached to the RDS instance"
  type        = string
}

variable "db_name" {
  description = "Initial PostgreSQL database name created inside RDS"
  type        = string
}

variable "db_username" {
  description = "Master username for PostgreSQL"
  type        = string
}

variable "db_password" {
  description = "Master password for PostgreSQL"
  type        = string
  sensitive   = true
}

variable "db_instance_class" {
  description = "Free-tier eligible RDS instance class"
  type        = string
  default     = "db.t4g.micro"
}
