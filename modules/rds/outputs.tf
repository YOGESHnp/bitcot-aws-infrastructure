output "db_endpoint" {
  description = "RDS PostgreSQL connection endpoint (host:port)"
  value       = aws_db_instance.postgres.endpoint
}

output "db_address" {
  description = "RDS PostgreSQL hostname"
  value       = aws_db_instance.postgres.address
}

output "db_name" {
  description = "Name of the initial PostgreSQL database"
  value       = aws_db_instance.postgres.db_name
}

output "db_instance_id" {
  description = "ID of the initial PostgreSQL database"
  value = aws_db_instance.postgres.identifier
}
