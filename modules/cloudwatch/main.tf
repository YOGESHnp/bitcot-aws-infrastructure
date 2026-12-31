import {
  to = aws_cloudwatch_log_group.get_tasks
  id = "/aws/lambda/${var.get_tasks_function_name}"
}

import {
  to = aws_cloudwatch_log_group.create_task
  id = "/aws/lambda/${var.create_task_function_name}"
}


# SNS Topic for CloudWatch Operational Alerts
resource "aws_sns_topic" "alerts" {
  name = "${var.project_name}-operational-alerts"
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

# Explicit CloudWatch Log Groups for Lambda Functions (7-day retention)
resource "aws_cloudwatch_log_group" "get_tasks" {
  name              = "/aws/lambda/${var.get_tasks_function_name}"
  retention_in_days = 7
}

resource "aws_cloudwatch_log_group" "create_task" {
  name              = "/aws/lambda/${var.create_task_function_name}"
  retention_in_days = 7
}

# 1. Lambda Errors Alarm (GetTasks)
resource "aws_cloudwatch_metric_alarm" "lambda_get_tasks_errors" {
  alarm_name          = "${var.project_name}-get-tasks-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 0
  alarm_description   = "Alert when bitcot-get-tasks Lambda throws any error"
  treat_missing_data  = "notBreaching"

  dimensions = {
    FunctionName = var.get_tasks_function_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

# 2. Lambda Latency / Duration Alarm (CreateTask > 3 seconds)
resource "aws_cloudwatch_metric_alarm" "lambda_create_task_latency" {
  alarm_name          = "${var.project_name}-create-task-high-latency"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Duration"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Average"
  threshold           = 3000
  alarm_description   = "Alert when bitcot-create-task average latency exceeds 3000ms"
  treat_missing_data  = "notBreaching"

  dimensions = {
    FunctionName = var.create_task_function_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

# 3. ECS Service High CPU Alarm (> 80%)
resource "aws_cloudwatch_metric_alarm" "ecs_high_cpu" {
  alarm_name          = "${var.project_name}-ecs-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/ECS"
  period              = 60
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "Alert when GraphQL ECS service CPU exceeds 80%"
  treat_missing_data  = "notBreaching"

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.ecs_service_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

# 4. ECS Service High Memory Alarm (> 80%)
resource "aws_cloudwatch_metric_alarm" "ecs_high_memory" {
  alarm_name          = "${var.project_name}-ecs-high-memory"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "MemoryUtilization"
  namespace           = "AWS/ECS"
  period              = 60
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "Alert when GraphQL ECS service Memory exceeds 80%"
  treat_missing_data  = "notBreaching"

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.ecs_service_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

# 5. RDS High CPU Alarm (> 80%)
resource "aws_cloudwatch_metric_alarm" "rds_high_cpu" {
  alarm_name          = "${var.project_name}-rds-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  period              = 60
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "Alert when RDS PostgreSQL CPU utilization exceeds 80%"

  dimensions = {
    DBInstanceIdentifier = var.rds_instance_id
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

# 6. RDS Database Connections Alarm (> 50 connections on db.t4g.micro)
resource "aws_cloudwatch_metric_alarm" "rds_high_connections" {
  alarm_name          = "${var.project_name}-rds-high-connections"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "DatabaseConnections"
  namespace           = "AWS/RDS"
  period              = 60
  statistic           = "Average"
  threshold           = 50
  alarm_description   = "Alert when RDS PostgreSQL active connections exceed 50"

  dimensions = {
    DBInstanceIdentifier = var.rds_instance_id
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}
