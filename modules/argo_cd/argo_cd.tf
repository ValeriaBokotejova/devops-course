resource "kubernetes_namespace_v1" "argocd" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "argo_cd" {
  name       = var.release_name
  namespace  = kubernetes_namespace_v1.argocd.metadata[0].name
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = var.chart_version

  values = [
    file("${path.module}/values.yaml")
  ]

  depends_on = [
    kubernetes_namespace_v1.argocd
  ]
}

resource "helm_release" "argo_applications" {
  name      = "argo-applications"
  namespace = kubernetes_namespace_v1.argocd.metadata[0].name
  chart     = "${path.module}/charts"

  values = [
    templatefile("${path.module}/charts/values.yaml", {
      repo_url        = var.repo_url
      app_name        = var.app_name
      app_namespace   = var.app_namespace
      chart_path      = var.chart_path
      target_revision = var.target_revision
    })
  ]

  depends_on = [
    helm_release.argo_cd
  ]
}