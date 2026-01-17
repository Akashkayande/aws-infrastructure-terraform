variable "vpc_id" {
  description = "VPC ID where security groups will be created"
  type        = string
}

variable "name_prefix" {
  description = "Prefix used for naming security groups"
  type        = string
}

variable "db_port" {
  description = "Database port (e.g. 5432, 3306)"
  type        = number
}

variable "tags" {
  description = "Common tags applied to all security groups"
  type        = map(string)
}
