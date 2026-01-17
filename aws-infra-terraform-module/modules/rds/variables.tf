variable "name_prefix" {
  type        = string
  description = "Prefix used for naming RDS resources (e.g., prod-app)"
}

variable "db_subnet_ids" {
  type        = list(string)
  description = "List of private database subnet IDs for the RDS subnet group"
}

variable "vpc_security_group_ids" {
  type        = list(string)
  description = "Security group IDs attached to the RDS instance"
}

variable "db_engine" {
  type        = string
  description = "Database engine type (e.g., postgres, mysql)"
}

variable "engine_version" {
  type        = string
  description = "Database engine version (e.g., 15.3 for PostgreSQL)"
}

variable "instance_class" {
  type        = string
  description = "RDS instance class (e.g., db.t3.micro)"
}

variable "allocated_storage" {
  type        = number
  description = "Initial storage size in GB for the RDS instance"
}

variable "max_allocated_storage" {
  type        = number
  description = "Maximum storage size in GB for autoscaling storage"
}

variable "db_username" {
  type        = string
  sensitive   = true
  description = "Master database username (should be sourced from Secrets Manager)"
}

variable "multi_az" {
  type        = bool
  default     = true
  description = "Enable Multi-AZ deployment for high availability"
}

variable "backup_retention_days" {
  type        = number
  default     = 7
  description = "Number of days to retain automated database backups"
}

variable "tags" {
  type        = map(string)
  description = "Common tags applied to all RDS resources"
}
