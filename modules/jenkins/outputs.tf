output "jenkins_namespace" {
  value = kubernetes_namespace_v1.jenkins.metadata[0].name
}

output "jenkins_release_name" {
  value = helm_release.jenkins.name
}

output "jenkins_port_forward_command" {
  value = "kubectl port-forward svc/jenkins 8080:8080 -n ${var.namespace}"
}