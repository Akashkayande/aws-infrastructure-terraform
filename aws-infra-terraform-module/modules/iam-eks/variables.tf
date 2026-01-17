variable "name_prefix" {
  description = "Prefix used for naming IAM roles"
  type        = string
}

variable "tags" {
  description = "Common tags for IAM resources"
  type        = map(string)
}
