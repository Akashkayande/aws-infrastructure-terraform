module "networking" {
  source = "./modules/networking"

  environment     = var.environment
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  db_subnets      = var.db_subnets
  tags = local.common_tags
}

module "security_groups" {
  source = "./modules/security-groups"

  vpc_id      = module.networking.vpc_id
  name_prefix = local.name_prefix
  db_port     = var.db_port
  tags        = local.common_tags
}

module "s3" {
  source = "./modules/s3"

  bucket_name        = var.s3_bucket_name
  versioning_enabled = true
  tags               = local.common_tags
}

module "ecr" {
  source = "./modules/ecr"

  ecr_repository_name = var.ecr_repository_name
  tags                = local.common_tags
}

module "iam_ec2" {
  source = "./modules/iam-ec2"

  name_prefix   = local.name_prefix
  aws_region    = var.aws_region
  s3_bucket_arn = module.s3.bucket_arn
  tags          = local.common_tags
}

module "alb" {
  source = "./modules/alb"

  name_prefix            = local.name_prefix
  vpc_id                 = module.networking.vpc_id
  public_subnet_ids      = module.networking.public_subnet_ids
  alb_security_group_id  = module.security_groups.alb_sg_id
  domain_name            = var.domain_name
  tags                   = local.common_tags
}


module "ec2" {
  source = "./modules/ec2"

  name_prefix               = local.name_prefix
  instance_type             = var.instance_type
  iam_instance_profile_name = module.iam_ec2.instance_profile_name
  security_group_ids        = [module.security_groups.ec2_sg_id]
  private_subnet_ids        = module.networking.private_subnet_ids
  target_group_arns         = [module.alb.target_group_arn]

  asg_min_size         = var.asg_min_size
  asg_max_size         = var.asg_max_size
  asg_desired_capacity = var.asg_desired_capacity

  tags = local.common_tags
}

module "iam_eks" {
  source = "./modules/iam-eks"

  name_prefix = local.name_prefix
  tags        = local.common_tags
}

module "eks" {
  source = "./modules/eks"

  cluster_name       = "${local.name_prefix}-eks"
  cluster_role_arn  = module.iam_eks.eks_cluster_role_arn
  node_group_name   = "${local.name_prefix}-node-group"
  node_role_arn     = module.iam_eks.eks_node_role_arn
  private_subnet_ids = module.networking.private_subnet_ids

  instance_types    = ["t3.medium"]
  node_min_size     = var.node_min_size
  node_max_size     = var.node_max_size
  node_desired_size = var.node_desired_size

  tags = local.common_tags
}

module "rds" {
  source = "./modules/rds"

  name_prefix            = local.name_prefix
  db_subnet_ids          = module.networking.private_db_subnet_ids
  vpc_security_group_ids = [module.security_groups.rds_sg_id]

  db_engine              = var.db_engine 
  engine_version         = var.engine_version
  instance_class         = var.db_instance_class
  allocated_storage      = var.db_allocated_storage
  max_allocated_storage  = var.db_max_allocated_storage
  db_username            = var.db_username

  tags = local.common_tags
}

module "secrets" {
  source = "./modules/secrets"

  secret_name   = "${local.name_prefix}-db-secret"
  secret_values = {
    username = var.db_username
    password = var.db_password
  }

  tags = local.common_tags
}

module "cloudwatch" {
  source = "./modules/cloudwatch"

  name_prefix       = local.name_prefix
  aws_region        = var.aws_region
  asg_name          = module.ec2.asg_name
  eks_cluster_name  = module.eks.cluster_name
  email             = var.email
  ec2_role_name     = module.iam_ec2.iam_role_name
  eks_node_role_name = module.iam_eks.eks_node_role_name

  tags = local.common_tags
}




