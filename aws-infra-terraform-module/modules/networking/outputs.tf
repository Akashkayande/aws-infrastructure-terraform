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

output "private_db_subnet_ids" {
  description = "List of private subnet IDs"
  value       = aws_subnet.db[*].id
}