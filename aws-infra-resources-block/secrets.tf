// we allready add rds database credentials in a aws secret manager , now we retrive the credentials from aws secret manager using data source block 

data "aws_secretsmanager_secret" "db_secret" {
  name = "prod/db/credentials"
}

data "aws_secretsmanager_secret_version" "db_secret_version" {
  secret_id = data.aws_secretsmanager_secret.db_secret.id
}

locals {
  db_credentials = jsondecode(
    data.aws_secretsmanager_secret_version.db_secret_version.secret_string
  )
}