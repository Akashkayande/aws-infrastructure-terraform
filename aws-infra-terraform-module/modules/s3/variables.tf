variable "bucket_name" {
  type        = string
  description = "Name of the S3 bucket"
}
variable "versioning_enabled" {
  type        = bool
  description = "Enable versioning on the S3 bucket"
  default     = true
}
variable "tags" {
  type        = map(string)
  description = "Common tags applied to all S3 resources"
}
