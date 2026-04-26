output "db_subnet_group_name" {
  value = aws_db_subnet_group.this.name
}

output "security_group_id" {
  value = aws_security_group.this.id
}

output "rds_endpoint" {
  value = var.use_aurora ? null : aws_db_instance.this[0].endpoint
}

output "rds_identifier" {
  value = var.use_aurora ? null : aws_db_instance.this[0].identifier
}

output "aurora_cluster_endpoint" {
  value = var.use_aurora ? aws_rds_cluster.this[0].endpoint : null
}

output "aurora_cluster_identifier" {
  value = var.use_aurora ? aws_rds_cluster.this[0].cluster_identifier : null
}