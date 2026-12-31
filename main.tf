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

