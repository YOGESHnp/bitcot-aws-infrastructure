output "github_app_role_arn" {
  description = "IAM Role ARN for bitcot-graphql-app CI/CD"
  value       = module.oidc.github_app_role_arn
}

output "github_infra_role_arn" {
  description = "IAM Role ARN for bitcot-aws-infrastructure CI/CD"
  value       = module.oidc.github_infra_role_arn
}

output "vpc_id" {
  description = "ID of the VPC"
  value       = module.networking.vpc_id
}

output "vpc_name" {
  description = "Name of the VPC"
  value       = module.networking.vpc_name
}


output "rds_endpoint" {
  description = "RDS PostgreSQL endpoint"
  value       = module.rds.db_endpoint
}

output "rds_db_name" {
  description = "RDS database name"
  value       = module.rds.db_name
}

output "ecr_repository_url" {
  description = "ECR repository URL for GitHub Actions"
  value       = module.ecr.ecr_repository_url
}

output "ecr_repo_name" {
  description = "ECR repository name for GitHub Actions"
  value       = module.ecr.ecr_repository_name
}

output "lambda_functions" {
  description = "Deployed Lambda function names"
  value = {
    get_tasks   = module.lambda.get_tasks_function_name
    create_task = module.lambda.create_task_function_name
    migrate_db  = module.lambda.migrate_db_function_name
  }
}

output "ecs_cluster_name" {
  value = module.ecs.ecs_cluster_name
}

output "ecs_service_name" {
  value = module.ecs.ecs_service_name
}

output "cloudwatch_sns_topic_arn" {
  description = "SNS Topic ARN for CloudWatch alert notifications"
  value       = module.cloudwatch.sns_alerts_topic_arn
}

output "cloudwatch_alarms" {
  description = "Active CloudWatch alarms monitoring Lambda, ECS, and RDS"
  value       = module.cloudwatch.alarm_names
}

output "frontend_bucket_name" {
  value = module.frontend.frontend_bucket_name
}

# output "cloudfront_distribution_id" {
#   value = module.frontend.cloudfront_distribution_id
# }

# output "frontend_https_url" {
#   value = module.frontend.frontend_https_url
# }

output "frontend_website_url" {
  value = module.frontend.frontend_website_url
}


