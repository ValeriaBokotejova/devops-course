variable "name" {
  type        = string
  description = "Base name for RDS resources"
  default     = "lesson-db"
}

variable "use_aurora" {
  type        = bool
  description = "If true, creates Aurora cluster. If false, creates regular RDS instance"
  default     = false
}

variable "vpc_id" {
  type        = string
  description = "VPC ID for database security group"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for DB subnet group"
}

variable "allowed_cidr_blocks" {
  type        = list(string)
  description = "CIDR blocks allowed to connect to database"
  default     = ["10.0.0.0/16"]
}

variable "engine" {
  type        = string
  description = "Database engine: postgres, mysql, aurora-postgresql or aurora-mysql"
  default     = "postgres"
}

variable "engine_version" {
  type        = string
  description = "Database engine version"
  default     = "16.3"
}

variable "parameter_group_family" {
  type        = string
  description = "Parameter group family, for example postgres16 or aurora-postgresql16"
  default     = "postgres16"
}

variable "instance_class" {
  type        = string
  description = "Database instance class"
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  type        = number
  description = "Allocated storage for regular RDS instance"
  default     = 20
}

variable "storage_type" {
  type        = string
  description = "Storage type for regular RDS instance"
  default     = "gp2"
}

variable "multi_az" {
  type        = bool
  description = "Enable Multi-AZ for regular RDS instance"
  default     = false
}

variable "database_name" {
  type        = string
  description = "Initial database name"
  default     = "appdb"
}

variable "username" {
  type        = string
  description = "Database master username"
  default     = "adminuser"
}

variable "password" {
  type        = string
  description = "Database master password"
  sensitive   = true
}

variable "db_port" {
  type        = number
  description = "Database port"
  default     = 5432
}

variable "publicly_accessible" {
  type        = bool
  description = "Whether database should be publicly accessible"
  default     = false
}

variable "skip_final_snapshot" {
  type        = bool
  description = "Skip final snapshot when destroying database"
  default     = true
}

variable "deletion_protection" {
  type        = bool
  description = "Protect database from deletion"
  default     = false
}

variable "log_statement" {
  type        = string
  description = "Database log_statement parameter"
  default     = "none"
}

variable "work_mem" {
  type        = string
  description = "Database work_mem parameter"
  default     = "4096"
}