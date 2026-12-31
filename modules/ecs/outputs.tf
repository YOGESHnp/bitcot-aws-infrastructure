output "ecs_cluster_name" {
  value = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  value = aws_ecs_service.graphql.name
}

output "get_tasks_function_arn" {
  value = aws_lambda_function.get_tasks.arn
}

output "create_task_function_arn" {
  value = aws_lambda_function.create_task.arn
}
