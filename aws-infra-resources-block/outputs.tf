
output "vpc_id" {
  description = "VPC ID for the environment"
  value       = aws_vpc.this.id
}


output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = aws_subnet.private[*].id
}


output "alb_security_group_id" {
  description = "Security Group ID attached to ALB"
  value       = aws_security_group.alb_sg.id
}

output "ec2_security_group_id" {
  description = "Security Group ID attached to EC2 instances"
  value       = aws_security_group.ec2_sg.id
}

output "rds_security_group_id" {
  description = "Security Group ID attached to RDS"
  value       = aws_security_group.rds_sg.id
}

output "autoscaling_group_name" {
  description = "Auto Scaling Group name"
  value       = aws_autoscaling_group.app.name
}


output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_lb.alb.dns_name
}

output "aws_db_instance" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_db_instance.db.id
}

output "ecr_repository_url" {
  description = "ECR repository URL for application images"
  value       = aws_ecr_repository.app.repository_url
}


output "s3_bucket_name" {
  description = "S3 bucket used for application assets"
  value       = aws_s3_bucket.app_bucket.id
}
