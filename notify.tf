resource "aws_s3_bucket_notification" "bucket_notify" {
  bucket = aws_s3_bucket.bucket_for_lambda.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.s3_lambda.arn
    events              = ["s3:ObjectCreated:*"]
  }

  depends_on = [aws_lambda_permission.allow_s3]
}
