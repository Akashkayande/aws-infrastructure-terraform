resource "aws_db_subnet_group" "db" {
  subnet_ids = aws_subnet.db[*].id
  tags       = local.common_tags
}

resource "aws_db_instance" "db" {
  identifier              = "${local.name_prefix}-db"
  engine                  = var.db_engine 
  instance_class          = var.db_instance_class
  allocated_storage       = var.db_allocated_storage

  username = jsondecode(
    aws_secretsmanager_secret_version.db_secret_value.secret_string
  )["username"]

  password = jsondecode(
    aws_secretsmanager_secret_version.db_secret_value.secret_string
  )["password"]

  db_subnet_group_name    = aws_db_subnet_group.db.name
  vpc_security_group_ids  = [aws_security_group.rds_sg.id]
  multi_az                = true
  storage_encrypted       = true
  backup_retention_period = 7
  skip_final_snapshot     = false
  deletion_protection = true

  lifecycle {
    prevent_destroy = true
  }

  tags = local.common_tags
}
