# output "frontend_bucket_name" {
#   value = aws_s3_bucket.frontend.id
# }

# output "cloudfront_distribution_id" {
#   value = aws_cloudfront_distribution.frontend.id
# }

# output "frontend_https_url" {
#   value = "https://${aws_cloudfront_distribution.frontend.domain_name}"
# }

output "frontend_bucket_name" {
  value = aws_s3_bucket.frontend.id
}

output "frontend_website_url" {
  value = "http://${aws_s3_bucket_website_configuration.frontend.website_endpoint}"
}