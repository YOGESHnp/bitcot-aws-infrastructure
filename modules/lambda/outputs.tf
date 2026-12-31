output "get_tasks_function_name" {
  value = aws_lambda_function.get_tasks.function_name
}

output "create_task_function_name" {
  value = aws_lambda_function.create_task.function_name
}

output "migrate_db_function_name" {
  value = aws_lambda_function.migrate_db.function_name
}

output "lambda_security_group_id" {
  value = aws_security_group.lambda.id
}

output "get_tasks_function_arn" {
  value = aws_lambda_function.get_tasks.arn
}

output "create_task_function_arn" {
  value = aws_lambda_function.create_task.arn
}
