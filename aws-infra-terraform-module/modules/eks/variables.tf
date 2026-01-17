variable "cluster_name" {
  type        = string
  description = "EKS cluster name"
}

variable "cluster_role_arn" {
  type        = string
  description = "IAM role ARN for EKS control plane"
}

variable "node_group_name" {
  type        = string
  description = "EKS node group name"
}

variable "node_role_arn" {
  type        = string
  description = "IAM role ARN for worker nodes"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnets for EKS cluster and nodes"
}

variable "instance_types" {
  type        = list(string)
  description = "Instance types for worker nodes"
}

variable "node_min_size" {
  type        = number
}

variable "node_max_size" {
  type        = number
}

variable "node_desired_size" {
  type        = number
}

variable "tags" {
  type        = map(string)
}
