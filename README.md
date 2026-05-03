# DevOps Final Project (Terraform + EKS + CI/CD)

## Overview

This project implements a complete DevOps infrastructure on AWS using Terraform.
It includes Kubernetes (EKS), CI/CD pipeline with Jenkins, GitOps with Argo CD, and monitoring with Prometheus and Grafana.

---

## Components

* AWS VPC (networking)
* EKS (Kubernetes cluster)
* ECR (Docker registry)
* Jenkins (CI pipeline)
* Argo CD (CD / GitOps)
* RDS (database module)
* Prometheus + Grafana (monitoring)

---

## Project Structure

* `modules/` — reusable Terraform modules
* `charts/` — Helm charts (Django app)
* `Django/` — application source code + Dockerfile + Jenkinsfile

---

## How to Run

```bash
terraform init
terraform plan
terraform apply
```

---

## Verification

Check Kubernetes resources:

```bash
kubectl get all -n jenkins
kubectl get all -n argocd
kubectl get all -n monitoring
```

Access services:

```bash
kubectl port-forward svc/jenkins 8080:8080 -n jenkins
kubectl port-forward svc/argocd-server 8081:443 -n argocd
kubectl port-forward svc/grafana 3000:80 -n monitoring
```

---

## CI/CD Flow

1. Jenkins builds Docker image using Kaniko
2. Image is pushed to Amazon ECR
3. Jenkins updates Helm chart (`values.yaml`)
4. Argo CD detects changes and deploys automatically to Kubernetes

---

## Cleanup

To avoid AWS charges:

```bash
terraform destroy
```

### Cost Warning

AWS resources such as EKS, RDS, and NAT Gateway may incur costs.
To safely validate this project, it is sufficient to run:

```bash
terraform validate
terraform plan
```

without executing terraform apply.