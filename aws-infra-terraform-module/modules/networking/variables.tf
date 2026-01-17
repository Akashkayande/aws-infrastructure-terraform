variable "environment" {
  type        = string
  description = "Environment name (dev/stage/prod)"
}
variable "vpc_cidr" {
  type        = string
  description = "CIDR block for VPC"
}

variable "public_subnets" {
  type        = list(string)
  description = "Public subnet CIDRs"
}

variable "private_subnets" {
  type        = list(string)
  description = "Private application subnet CIDRs"
}

variable "db_subnets" {
  type        = list(string)
  description = "Private database subnet CIDRs"
}

variable "tags" {
  description = "Common tags applied to all VPC resources"
  type        = map(string)
}