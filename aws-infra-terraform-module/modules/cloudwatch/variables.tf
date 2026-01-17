variable "name_prefix" {
  type        = string
  description = "Prefix used for naming CloudWatch resources such as alarms, dashboards, log groups, and SNS topics (e.g., prod-aws)."
}

variable "aws_region" {
  type        = string
  description = "AWS region where CloudWatch metrics, alarms, dashboards, and logs will be created and monitored."
}

variable "asg_name" {
  type        = string
  description = "Name of the Auto Scaling Group used to attach EC2-related CloudWatch alarms (e.g., high CPU utilization alarms)."
}

variable "eks_cluster_name" {
  type        = string
  description = "Name of the EKS cluster used for monitoring Kubernetes node and workload metrics via CloudWatch Container Insights."
}

variable "email" {
  type        = string
  description = "Email address used for SNS notifications when CloudWatch alarms are triggered."
}

variable "ec2_role_name" {
  type        = string
  description = "IAM role name attached to EC2 instances, used to grant permissions for sending logs and metrics to CloudWatch."
}

variable "eks_node_role_name" {
  type        = string
  description = "IAM role name attached to EKS worker nodes, used to grant permissions for CloudWatch logs and Container Insights."
}

variable "tags" {
  type        = map(string)
  description = "Common tags applied to all CloudWatch-related resources for cost tracking, environment identification, and governance."
}
