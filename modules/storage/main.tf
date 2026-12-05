resource "aws_s3_bucket" "project_bucket" {
  bucket = var.bucket_name
  tags   = var.common_tags
}