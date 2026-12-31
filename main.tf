module "oidc" {
  source = "./modules/oidc"

  aws_region      = var.aws_region
  project_name    = var.project_name
  github_username = var.github_username
  app_repo_name   = var.app_repo_name
  infra_repo_name = var.infra_repo_name
}

module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "security_groups" {
  source = "./modules/security-groups"

  project_name = var.project_name
  vpc_id       = module.networking.vpc_id
  vpc_cidr     = var.vpc_cidr
}

module "rds" {
  source = "./modules/rds"

  project_name          = var.project_name
  private_subnet_ids    = module.networking.private_subnet_ids
  rds_security_group_id = module.security_groups.rds_security_group_id
  db_name               = var.db_name
  db_username           = var.db_username
  db_password           = var.db_password
}

module "ecr" {
  source = "./modules/ecr"

  project_name = var.project_name
}

module "lambda" {
  source = "./modules/lambda"

  project_name       = var.project_name
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids
  db_host            = module.rds.db_address
  db_name            = var.db_name
  db_username        = var.db_username
  db_password        = var.db_password
}

module "ecs" {
  source = "./modules/ecs"

  project_name              = var.project_name
  aws_region                = var.aws_region
  vpc_id                    = module.networking.vpc_id
  public_subnet_ids         = module.networking.public_subnet_ids
  ecr_repository_url        = module.ecr.ecr_repository_url
  get_tasks_function_arn    = module.lambda.get_tasks_function_arn
  create_task_function_arn  = module.lambda.create_task_function_arn
  get_tasks_function_name   = module.lambda.get_tasks_function_name
  create_task_function_name = module.lambda.create_task_function_name
}

module "cloudwatch" {
  source = "./modules/cloudwatch"

  project_name              = var.project_name
  get_tasks_function_name   = module.lambda.get_tasks_function_name
  create_task_function_name = module.lambda.create_task_function_name
  ecs_cluster_name          = module.ecs.ecs_cluster_name
  ecs_service_name          = module.ecs.ecs_service_name
  rds_instance_id           = module.rds.db_instance_id
  alert_email               = var.alert_email
}

import {
  to = module.cloudwatch.aws_cloudwatch_log_group.get_tasks
  id = "/aws/lambda/bitcot-get-tasks"
}

import {
  to = module.cloudwatch.aws_cloudwatch_log_group.create_task
  id = "/aws/lambda/bitcot-create-task"
}

module "frontend" {
  source            = "./modules/frontend"
  project_name      = var.project_name
  # ecs_origin_domain = join(".", ["ec2-13-203-229-110", "ap-south-1", "compute", "amazonaws", "com"])
}


