resource "aws_security_group" "lambda" {
  name        = "${var.project_name}-lambda-sg"
  description = "Security group for Lambda functions accessing RDS inside VPC"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-lambda-sg"
  }
}

resource "aws_iam_role" "lambda_exec" {
  name = "${var.project_name}-lambda-exec-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = join(".", ["lambda", "amazonaws", "com"]) }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_vpc_logs" {
  role       = aws_iam_role.lambda_exec.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}

locals {
  lambda_env = {
    DB_HOST     = var.db_host
    DB_PORT     = "5432"
    DB_NAME     = var.db_name
    DB_USER     = var.db_username
    DB_PASSWORD = var.db_password
    DB_SSL      = "true"
  }
}

resource "aws_lambda_function" "get_tasks" {
  function_name    = "bitcot-get-tasks"
  role             = aws_iam_role.lambda_exec.arn
  runtime          = "nodejs22.x"
  handler          = "handler.handler"
  filename         = "${var.app_repo_path}/dist/lambdas/get-tasks.zip"
  source_code_hash = filebase64sha256("${var.app_repo_path}/dist/lambdas/get-tasks.zip")
  memory_size      = 256
  timeout          = 10

  vpc_config {
    subnet_ids         = var.private_subnet_ids
    security_group_ids = [aws_security_group.lambda.id]
  }

  environment {
    variables = local.lambda_env
  }
}

resource "aws_lambda_function" "create_task" {
  function_name    = "bitcot-create-task"
  role             = aws_iam_role.lambda_exec.arn
  runtime          = "nodejs22.x"
  handler          = "handler.handler"
  filename         = "${var.app_repo_path}/dist/lambdas/create-task.zip"
  source_code_hash = filebase64sha256("${var.app_repo_path}/dist/lambdas/create-task.zip")
  memory_size      = 256
  timeout          = 10

  vpc_config {
    subnet_ids         = var.private_subnet_ids
    security_group_ids = [aws_security_group.lambda.id]
  }

  environment {
    variables = local.lambda_env
  }
}

resource "aws_lambda_function" "migrate_db" {
  function_name    = "bitcot-migrate-db"
  role             = aws_iam_role.lambda_exec.arn
  runtime          = "nodejs22.x"
  handler          = "handler.handler"
  filename         = "${var.app_repo_path}/dist/lambdas/migrate.zip"
  source_code_hash = filebase64sha256("${var.app_repo_path}/dist/lambdas/migrate.zip")
  memory_size      = 256
  timeout          = 15

  vpc_config {
    subnet_ids         = var.private_subnet_ids
    security_group_ids = [aws_security_group.lambda.id]
  }

  environment {
    variables = local.lambda_env
  }
}
