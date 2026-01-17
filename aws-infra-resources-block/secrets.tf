resource "aws_secretsmanager_secret" "db_secret" {
  name        = "${local.name_prefix}-db-secret"
  description = "Database credentials for production RDS"

  recovery_window_in_days = 7

  tags = local.common_tags
}

resource "aws_secretsmanager_secret_version" "db_secret_value" {
  secret_id = aws_secretsmanager_secret.db_secret.id

  secret_string = jsonencode({
    username = var.username
    password = var.password
  })
}
