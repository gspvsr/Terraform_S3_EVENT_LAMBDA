variable "common_tags" {
  type = map(string)
  default = {
    Project     = "s3-lambda-notify"
    Environment = "dev"
    Owner       = "devops"
  }
}


variable "s3_common_tags" {
  type = map(string)
  default = {
    Project     = "s3-lambda-notify"
    Environment = "dev"
    Owner       = "devops"
  }
}