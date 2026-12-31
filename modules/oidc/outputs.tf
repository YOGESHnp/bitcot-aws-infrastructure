output "oidc_provider_arn" {
  description = "ARN of the GitHub OIDC provider"
  value       = aws_iam_openid_connect_provider.github.arn
}

output "github_app_role_arn" {
  description = "IAM Role ARN for bitcot-graphql-app GitHub Actions"
  value       = aws_iam_role.github_app.arn
}

output "github_infra_role_arn" {
  description = "IAM Role ARN for bitcot-aws-infrastructure GitHub Actions"
  value       = aws_iam_role.github_infra.arn
}
