variable "name_prefix" {
  type        = string
  description = "Prefix used for naming EC2, Launch Template, and Auto Scaling Group resources"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type used by Auto Scaling Group (e.g., t3.micro, t3.medium)"
}

variable "iam_instance_profile_name" {
  type        = string
  description = "IAM instance profile name attached to EC2 instances for AWS service access"
}

variable "security_group_ids" {
  type        = list(string)
  description = "List of security group IDs attached to EC2 instances"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs where EC2 instances will be launched"
}

variable "target_group_arns" {
  type        = list(string)
  description = "List of ALB target group ARNs to register EC2 instances"
}

variable "asg_min_size" {
  type        = number
  description = "Minimum number of EC2 instances in the Auto Scaling Group"
}

variable "asg_max_size" {
  type        = number
  description = "Maximum number of EC2 instances in the Auto Scaling Group"
}

variable "asg_desired_capacity" {
  type        = number
  description = "Desired number of EC2 instances to run in the Auto Scaling Group"
}

variable "tags" {
  type        = map(string)
  description = "Common tags applied to EC2 instances and related resources"
}
