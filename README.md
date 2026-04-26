# Lesson 7: Helm, EKS and ECR

This project creates an AWS Kubernetes environment with Terraform and deploys a simple Django application using Helm.

## What is included

- VPC with public and private subnets
- ECR repository for the Docker image
- EKS cluster with managed node group
- Helm chart for the Django application
- Kubernetes Deployment, Service, ConfigMap and HPA

## Project structure

```text
lesson-7/
├── main.tf
├── backend.tf
├── outputs.tf
├── modules/
│   ├── s3-backend/
│   ├── vpc/
│   ├── ecr/
│   └── eks/
├── charts/
│   └── django-app/
└── Django/
    ├── Dockerfile
    └── docker-compose.yaml
```

## Terraform

1. Initialize and apply infrastructure:

```
terraform init
terraform validate
terraform plan
terraform apply
```

2. Connect to EKS

```
aws eks update-kubeconfig --region us-west-2 --name lesson-7-eks
kubectl get nodes
```

3. Build Docker image

```
docker build -t lesson-7-django ./Django
```

4. Push Docker image to ECR

    - Get ECR repository URL:

    ```
    terraform output ecr_repo_url
    ```

    - Login to ECR:
    ```
    aws ecr get-login-password --region us-west-2 | docker login --username AWS --password-stdin <account_id>.dkr.ecr.us-west-2.amazonaws.com
    ```

    - Tag and push image:

    ```
    docker tag lesson-7-django:latest <ecr_repo_url>:latest
    docker push <ecr_repo_url>:latest
    ```

5. Deploy with Helm

Update charts/django-app/values.yaml and set the ECR repository URL:

```
image:
  repository: "<ecr_repo_url>"
  tag: "latest"
```

Install the Helm chart:

```
helm upgrade --install django-app ./charts/django-app
```

6. Verify deployment

```
kubectl get pods
kubectl get svc
kubectl get hpa
kubectl get configmap
```

Expected result:

- Pods are running
- Service type is LoadBalancer
- HPA exists with 2 minimum replicas and 6 maximum replicas
- ConfigMap is created and used by the Deployment via envFrom


## Free-tier note

For the free-tier demo run, `replicaCount` and HPA `minReplicas` were set to `1` because `t3.micro` nodes have a low pod limit. The chart supports autoscaling through `values.yaml`, and `maxReplicas` is set to `6`.

### Cleanup

To avoid extra AWS costs, destroy all created resources after testing:

```
terraform destroy
```
