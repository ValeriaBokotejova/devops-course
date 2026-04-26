resource "kubernetes_namespace_v1" "jenkins" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "jenkins" {
  name       = var.release_name
  namespace  = kubernetes_namespace_v1.jenkins.metadata[0].name
  repository = "https://charts.jenkins.io"
  chart      = "jenkins"
  version    = var.chart_version

  values = [
    file("${path.module}/values.yaml")
  ]

  set = [
    {
      name  = "controller.admin.username"
      value = var.admin_user
    }
  ]

  set_sensitive = [
    {
      name  = "controller.admin.password"
      value = var.admin_password
    }
  ]

  depends_on = [
    kubernetes_namespace_v1.jenkins
  ]
}