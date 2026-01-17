variable "aws_region" {
  type        = string
  description = "AWS region for all resources"
}

variable "environment" {
  type        = string
  description = "Environment name (dev/stage/prod)"
}

variable "project_name" {
  type        = string
  description = "Project name used for resource naming"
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

variable "instance_type" {
  type        = string
  description = "EC2 instance type for application"
}

variable "asg_min_size" {
  type        = number
  description = "Minimum EC2 instances"
}

variable "asg_max_size" {
  type        = number
  description = "Maximum EC2 instances"
}

variable "asg_desired_capacity" {
  type        = number
  description = "Desired EC2 instances"
}

variable "db_engine" {
  type        = string
  description = "Database engine (postgres/mysql)"
}

variable "db_instance_class" {
  type        = string
  description = "RDS instance class"
}

variable "db_allocated_storage" {
  type        = number
  description = "Database storage size (GB)"
}

variable "db_port" {
  type        = number
  description = "Database port"
}
variable "domain_name" {
  type        = string
  description = "domain_name"
}

variable "email" {
  type        = string
  description = "domain_name"
}


variable "s3_bucket_name" {
  type        = string
  description = "S3 bucket for application assets"
}
variable "username" {
  type        = string
  description = "rds username"
  sensitive = true
}
variable "password" {
  type        = string
  description = "rds password"
  sensitive = true
}

variable "ecr_repository_name" {
  type        = string
  description = "ECR repository name"
}
