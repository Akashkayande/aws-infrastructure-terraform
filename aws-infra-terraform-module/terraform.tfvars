aws_region  = "us-east-1"
environment = "prod"
project_name = "aws-production-infra"

vpc_cidr = "10.0.0.0/16"

public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]
db_subnets      = ["10.0.5.0/24", "10.0.6.0/24"]

instance_type = "t3.micro"

asg_min_size         = 2
asg_max_size         = 4
asg_desired_capacity = 2

node_min_size        = 2
node_max_size        = 4
node_desired_size    = 2

db_engine             = "postgres"
db_instance_class     = "db.t3.micro"
db_allocated_storage  = 20
db_max_allocated_storage = 50 
engine_version        = "15.3"
db_port               = 5432
db_username           = "rds_database"
db_password           = "rds_pass"

domain_name          = "app.example.com"
email                = "example@gmail.com"

s3_bucket_name       = "prod-app-bucket"
ecr_repository_name  = "prod-app-repo"
