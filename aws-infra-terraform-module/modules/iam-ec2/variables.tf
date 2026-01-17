variable "name_prefix" {
  description = "Prefix used for IAM resource names"
  type        = string
}

variable "aws_region" {
  description = "AWS region (required for CloudWatch ARN)"
  type        = string
}

variable "s3_bucket_arn" {
  description = "ARN of S3 bucket EC2 needs access to"
  type        = string
}

variable "tags" {
  description = "Common tags applied to IAM resources"
  type        = map(string)
}
