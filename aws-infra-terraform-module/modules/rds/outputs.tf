output "db_instance_id" {
  description = "RDS instance ID"
  value       = aws_db_instance.this.id
}
output "db_secret_arn" {
  description = "AWS-managed DB credentials secret"
  value       = aws_db_instance.this.master_user_secret[0].secret_arn
}
