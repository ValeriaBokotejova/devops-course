provider "aws" {
  region = "us-west-2"
}

module "s3_backend" {
  source      = "./modules/s3-backend"
  bucket_name = "devops-tf-state-lesson-8-9-2026-0411-xyz"
  table_name  = "terraform-locks-lesson-8-9"
}

module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr_block     = "10.0.0.0/16"
  public_subnets     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnets    = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
  availability_zones = ["us-west-2a", "us-west-2b", "us-west-2c"]
  vpc_name           = "lesson-8-9-vpc"
}

module "ecr" {
  source       = "./modules/ecr"
  ecr_name     = "lesson-8-9-ecr"
  scan_on_push = true
}

module "eks" {
  source          = "./modules/eks"
  cluster_name    = "lesson-8-9-eks"
  cluster_version = "1.32"
  subnet_ids      = module.vpc.private_subnet_ids
  vpc_id          = module.vpc.vpc_id
  node_group_name = "lesson-8-9-nodes"
  instance_types  = ["t3.micro"]
  desired_size    = 2
  min_size        = 2
  max_size        = 3
}

module "jenkins" {
  source = "./modules/jenkins"

  namespace      = "jenkins"
  release_name   = "jenkins"
  chart_version  = "5.9.18"
  admin_user     = "admin"
  admin_password = "admin12345"

  depends_on = [
    module.eks
  ]
}

module "argo_cd" {
  source = "./modules/argo_cd"

  namespace     = "argocd"
  release_name  = "argocd"
  chart_version = "9.5.4"

  repo_url        = "https://github.com/ValeriaBokotejova/devops-course.git"
  app_name        = "django-app"
  app_namespace   = "default"
  chart_path      = "charts/django-app"
  target_revision = "lesson-8-9"

  depends_on = [
    module.eks
  ]
}

module "rds" {
  source = "./modules/rds"

  name       = "lesson-db"
  use_aurora = false

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnet_ids

  engine                 = "postgres"
  engine_version         = "16.3"
  parameter_group_family = "postgres16"
  instance_class         = "db.t3.micro"
  db_port                = 5432

  database_name = "appdb"
  username      = "adminuser"
  password      = "ChangeMe12345!"

  multi_az = false

  depends_on = [
    module.vpc
  ]
}

module "monitoring" {
  source = "./modules/monitoring"

  depends_on = [module.eks]
}