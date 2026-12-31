output "sns_alerts_topic_arn" {
  description = "SNS Topic ARN for CloudWatch operational alarms"
  value       = aws_sns_topic.alerts.arn
}

output "lambda_log_groups" {
  description = "CloudWatch Log Group names for Lambda functions"
  value = [
    aws_cloudwatch_log_group.get_tasks.name,
    aws_cloudwatch_log_group.create_task.name
  ]
}

output "alarm_names" {
  description = "Configured CloudWatch Metric Alarm names"
  value = [
    aws_cloudwatch_metric_alarm.lambda_get_tasks_errors.alarm_name,
    aws_cloudwatch_metric_alarm.lambda_create_task_latency.alarm_name,
    aws_cloudwatch_metric_alarm.ecs_high_cpu.alarm_name,
    aws_cloudwatch_metric_alarm.ecs_high_memory.alarm_name,
    aws_cloudwatch_metric_alarm.rds_high_cpu.alarm_name,
    aws_cloudwatch_metric_alarm.rds_high_connections.alarm_name
  ]
}