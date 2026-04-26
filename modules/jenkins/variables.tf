variable "namespace" {
  type        = string
  description = "Namespace for Jenkins"
  default     = "jenkins"
}

variable "release_name" {
  type        = string
  description = "Helm release name"
  default     = "jenkins"
}

variable "chart_version" {
  type        = string
  description = "Jenkins Helm chart version"
  default     = "5.9.18"
}

variable "admin_user" {
  type        = string
  description = "Jenkins admin username"
  default     = "admin"
}

variable "admin_password" {
  type        = string
  description = "Jenkins admin password"
  sensitive   = true
}