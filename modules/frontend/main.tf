# resource "random_id" "bucket_suffix" {
#   byte_length = 4
# }

# # 1. Private S3 Bucket (Access Control: zero public access)
# resource "aws_s3_bucket" "frontend" {
#   bucket        = "${var.project_name}-frontend-${random_id.bucket_suffix.hex}"
#   force_destroy = true
# }

# resource "aws_s3_bucket_public_access_block" "frontend" {
#   bucket = aws_s3_bucket.frontend.id

#   block_public_acls       = true
#   block_public_policy     = true
#   ignore_public_acls      = true
#   restrict_public_buckets = true
# }

# # 2. CloudFront Origin Access Control (OAC) for S3
# resource "aws_cloudfront_origin_access_control" "frontend" {
#   name                              = "${var.project_name}-s3-oac"
#   description                       = "OAC for private S3 React frontend bucket"
#   origin_access_control_origin_type = "s3"
#   signing_behavior                  = "always"
#   signing_protocol                  = "sigv4"
# }

# # 3. CloudFront Distribution (S3 Caching + ECS GraphQL HTTPS Proxy + SSL Certificate)
# resource "aws_cloudfront_distribution" "frontend" {
#   enabled             = true
#   is_ipv6_enabled     = true
#   default_root_object = "index.html"
#   price_class         = "PriceClass_200"

#   origin {
#     domain_name              = aws_s3_bucket.frontend.bucket_regional_domain_name
#     origin_id                = "S3-Frontend"
#     origin_access_control_id = aws_cloudfront_origin_access_control.frontend.id
#   }

#   origin {
#     domain_name = var.ecs_origin_domain
#     origin_id   = "ECS-GraphQL"

#     custom_origin_config {
#       http_port              = 4000
#       https_port             = 443
#       origin_protocol_policy = "http-only"
#       origin_ssl_protocols   = ["TLSv1.2"]
#     }
#   }

#   # Route /graphql POST/GET requests to ECS GraphQL server with caching disabled
#   ordered_cache_behavior {
#     path_pattern           = "/graphql"
#     allowed_methods        = ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"]
#     cached_methods         = ["GET", "HEAD"]
#     target_origin_id       = "ECS-GraphQL"
#     viewer_protocol_policy = "redirect-to-https"

#     # AWS Managed CachingDisabled + AllViewerExceptHostHeader policies
#     cache_policy_id          = "4135ea2d-6df8-44a3-9df3-4b5a84be39ad"
#     origin_request_policy_id = "b689b0a8-53d0-40ab-baf2-68738e2966ac"
#   }

#   # Default behavior: serve & cache React frontend from private S3
#   default_cache_behavior {
#     allowed_methods        = ["GET", "HEAD", "OPTIONS"]
#     cached_methods         = ["GET", "HEAD"]
#     target_origin_id       = "S3-Frontend"
#     viewer_protocol_policy = "redirect-to-https"
#     compress               = true

#     # AWS Managed CachingOptimized policy
#     cache_policy_id = "658327ea-f89d-4fab-a63d-7e88639e58f6"
#   }

#   custom_error_response {
#     error_code            = 403
#     response_code         = 200
#     response_page_path    = "/index.html"
#     error_caching_min_ttl = 10
#   }

#   custom_error_response {
#     error_code            = 404
#     response_code         = 200
#     response_page_path    = "/index.html"
#     error_caching_min_ttl = 10
#   }

#   restrictions {
#     geo_restriction {
#       restriction_type = "none"
#     }
#   }

#   # Default CloudFront SSL/TLS Certificate (*.cloudfront.net)
#   viewer_certificate {
#     cloudfront_default_certificate = true
#   }
# }

# # 4. S3 Bucket Policy granting read access ONLY to this CloudFront Distribution
# resource "aws_s3_bucket_policy" "frontend_oac" {
#   bucket = aws_s3_bucket.frontend.id

#   policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [{
#       Sid       = "AllowCloudFrontServicePrincipalReadOnly"
#       Effect    = "Allow"
#       Principal = { Service = join(".", ["cloudfront", "amazonaws", "com"]) }
#       Action    = "s3:GetObject"
#       Resource  = "${aws_s3_bucket.frontend.arn}/*"
#       Condition = {
#         StringEquals = {
#           "AWS:SourceArn" = aws_cloudfront_distribution.frontend.arn
#         }
#       }
#     }]
#   })
# }

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "frontend" {
  bucket        = "${var.project_name}-frontend-${random_id.bucket_suffix.hex}"
  force_destroy = true
}

resource "aws_s3_bucket_public_access_block" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_website_configuration" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "index.html"
  }
}

resource "aws_s3_bucket_policy" "frontend_public_read" {
  bucket     = aws_s3_bucket.frontend.id
  depends_on = [aws_s3_bucket_public_access_block.frontend]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicReadGetObject"
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:GetObject"
      Resource  = "${aws_s3_bucket.frontend.arn}/*"
    }]
  })
}
