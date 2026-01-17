output "ecr_repository_url" {
  description = "ECR repository URL for application images"
  value       = aws_ecr_repository.app.repository_url
}