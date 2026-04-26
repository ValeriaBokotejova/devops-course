variable "namespace" {
  type        = string
  description = "Namespace for Argo CD"
  default     = "argocd"
}

variable "release_name" {
  type        = string
  description = "Argo CD Helm release name"
  default     = "argocd"
}

variable "chart_version" {
  type        = string
  description = "Argo CD Helm chart version"
  default     = "9.5.4"
}

variable "repo_url" {
  type        = string
  description = "Git repository URL"
}

variable "app_name" {
  type        = string
  description = "Argo CD application name"
  default     = "django-app"
}

variable "app_namespace" {
  type        = string
  description = "Kubernetes namespace for the application"
  default     = "default"
}

variable "chart_path" {
  type        = string
  description = "Path to the Helm chart in Git"
  default     = "charts/django-app"
}

variable "target_revision" {
  type        = string
  description = "Git branch tracked by Argo CD"
  default     = "lesson-8-9"
}