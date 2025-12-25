resource "aws_s3_bucket" "bucket_for_lambda" {
  bucket = "my-secure-event-bucket-12345"
  tags   = var.s3_common_tags

}
resource "aws_s3_bucket_versioning" "bucket_versioning" {
  bucket = aws_s3_bucket.bucket_for_lambda.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "block_existing" {
  bucket = aws_s3_bucket.bucket_for_lambda.id
  
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "encrypt_existing" {
  bucket = aws_s3_bucket.bucket_for_lambda.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
