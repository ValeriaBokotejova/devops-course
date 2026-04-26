output "s3_bucket" {
  value = module.s3_backend.bucket_name
}

output "dynamodb_table" {
  value = module.s3_backend.table_name
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "ecr_repo_url" {
  value = module.ecr.repository_url
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "jenkins_port_forward_command" {
  value = module.jenkins.jenkins_port_forward_command
}

output "argocd_port_forward_command" {
  value = module.argo_cd.argocd_port_forward_command
}

output "db_subnet_group_name" {
  value = module.rds.db_subnet_group_name
}

output "db_security_group_id" {
  value = module.rds.security_group_id
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}

output "aurora_cluster_endpoint" {
  value = module.rds.aurora_cluster_endpoint
}