output "argocd_namespace" {
  value = kubernetes_namespace_v1.argocd.metadata[0].name
}

output "argocd_release_name" {
  value = helm_release.argo_cd.name
}

output "argocd_port_forward_command" {
  value = "kubectl port-forward svc/argocd-server 8081:80 -n ${var.namespace}"
}