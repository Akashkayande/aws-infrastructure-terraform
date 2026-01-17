variable "aws_region" {
  description = "AWS region to deploy infrastructure"
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string
}

variable "project_name" {
  description = "Project name used for tagging and naming"
  type        = string
}

# ---------------- Networking ----------------

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "public_subnets" {
  description = "Public subnet CIDRs"
  type        = list(string)
}

variable "private_subnets" {
  description = "Private subnet CIDRs (EC2/EKS)"
  type        = list(string)
}

variable "db_subnets" {
  description = "Private subnet CIDRs dedicated for RDS"
  type        = list(string)
}

# ---------------- Compute ----------------

variable "instance_type" {
  description = "EC2 instance type for Auto Scaling Group"
  type        = string
}

variable "asg_min_size" {
  type        = number
  description = "Minimum number of EC2 instances"
}

variable "asg_max_size" {
  type        = number
  description = "Maximum number of EC2 instances"
}

variable "asg_desired_capacity" {
  type        = number
  description = "Desired number of EC2 instances"
}

variable "node_min_size" {
  type        = number
  description = "min number of nodes"
}

variable " node_max_size" {
  type        = number
  description = "max number of nodes"
}

variable " node_desired_size" {
  type        = number
  description = "Desired number of nodes"
}

# ---------------- Database ----------------

variable "db_engine" {
  description = "RDS engine type"
  type        = string
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
}

variable "db_allocated_storage" {
  description = "Initial RDS storage in GB"
  type        = number
}

variable "db_max_allocated_storage" {
  description = "max RDS storage in GB"
  type        = number
}
variable "engine_version" {
  description = "max RDS storage in GB"
  type        = string
}

variable "db_port" {
  description = "Database port"
  type        = number
}

variable "db_username" {
  description = "Database username (stored in Secrets Manager)"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Database password (stored in Secrets Manager)"
  type        = string
  sensitive   = true
}

# ---------------- App / DNS ----------------

variable "domain_name" {
  description = "Domain name for ALB"
  type        = string
}

variable "email" {
  description = "Email for CloudWatch SNS alerts"
  type        = string
}

# ---------------- Storage ----------------

variable "s3_bucket_name" {
  description = "S3 bucket for application assets"
  type        = string
}

variable "ecr_repository_name" {
  description = "ECR repository name"
  type        = string
}
