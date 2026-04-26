# Lesson 8-9: CI/CD with Jenkins, Terraform, Helm and Argo CD

## Overview

This project implements a basic CI/CD pipeline using:

- Terraform (infrastructure as code)
- AWS (EKS, ECR, VPC)
- Jenkins (CI)
- Helm (application packaging)
- Argo CD (CD / GitOps)

The pipeline automatically builds, pushes, and deploys a Django application.

---

## CI/CD Flow

1. Jenkins pipeline:
   - Builds Docker image from Django app
   - Pushes image to Amazon ECR
   - Updates Helm chart (`values.yaml`) with a new image tag
   - Pushes changes to Git repository

2. Argo CD:
   - Watches the Git repository
   - Detects changes in `charts/django-app`
   - Automatically syncs and deploys the application to Kubernetes

---

## Project Structure

```
modules/
├── vpc/
├── ecr/
├── eks/
├── jenkins/
└── argo_cd/

charts/
└── django-app/

Django/
├── Dockerfile
└── Jenkinsfile
```

## Terraform

**Initialize:**

```bash
terraform init
```

**Validate:**

```
terraform validate
```

**Plan:**

```
terraform plan
```

**Apply:**

```
terraform apply
```

### Jenkins

**After deployment:**

```
kubectl port-forward svc/jenkins 8080:8080 -n jenkins
```

**Open:**

```
http://localhost:8080
```

**Create a Pipeline job:**

- Repository: this project
- Branch: lesson-8-9
- Script Path: Django/Jenkinsfile

### Argo CD

**Access:**

```
kubectl port-forward svc/argocd-server 8081:80 -n argocd
```

**Open:**

```
http://localhost:8081
```

**Argo CD automatically syncs the application from:**

```
charts/django-app
```

### Notes
- The Jenkins pipeline uses Kubernetes Agent with Kaniko for building images.
- GitHub credentials are required in Jenkins for pushing changes.
- AWS credentials are required for pushing images to ECR.
- The application service is configured as ClusterIP to avoid creating an external AWS Load Balancer during homework validation.

### Cleanup

To remove all resources:

```
terraform destroy
```

### Important

To avoid unnecessary AWS costs, the infrastructure was validated using:

- terraform validate
- terraform plan

Running terraform apply will create paid resources such as:

- EKS cluster
- EC2 instances
- NAT Gateway