resource "aws_lambda_function" "s3_lambda" {
  function_name = "s3-object-notify"
  role          = aws_iam_role.lambda_role.arn
  handler       = "index.handler"
  runtime       = "python3.9"

  filename         = "lambda.zip"
  source_code_hash = filebase64sha256("lambda.zip")
  tags             = var.common_tags
}

