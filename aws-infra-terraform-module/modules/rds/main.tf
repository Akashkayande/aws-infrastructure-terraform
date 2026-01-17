resource "aws_db_subnet_group" "this" {
  name       = "${var.name_prefix}-db-subnet-group"
  subnet_ids = var.db_subnet_ids
  tags       = var.tags
}
resource "aws_db_instance" "this" {
  identifier = "${var.name_prefix}-db"

  engine         = var.db_engine
  engine_version = var.engine_version
  instance_class = var.instance_class

  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage

  username = var.db_username
  manage_master_user_password = true

  db_subnet_group_name  = aws_db_subnet_group.this.name
  vpc_security_group_ids = var.vpc_security_group_ids

  multi_az                = var.multi_az
  storage_encrypted       = true
  backup_retention_period = var.backup_retention_days

  skip_final_snapshot = false
  deletion_protection = true

  lifecycle {
    prevent_destroy = true
  }

  tags = var.tags
}
