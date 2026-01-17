terraform {
  backend "s3" {
    bucket         = "prod-terraform-state-123"
    key            = "infra/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
