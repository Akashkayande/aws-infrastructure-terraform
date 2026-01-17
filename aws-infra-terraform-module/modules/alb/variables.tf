variable "name_prefix" {
  type        = string
  description = "Prefix used for naming ALB resources"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where ALB is deployed"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Public subnet IDs for ALB"
}

variable "alb_security_group_id" {
  type        = string
  description = "Security group ID attached to ALB"
}
variable "domain_name" {
  type        = string
  description = "domain_name"
}

variable "health_check_path" {
  type        = string
  description = "Health check endpoint"
  default     = "/health"
}

variable "tags" {
  type        = map(string)
  description = "Common tags for all ALB resources"
}
