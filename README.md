# DevOps Course

This repository contains homework assignments for the DevOps CI/CD course.

## Terraform Infrastructure

This project contains Terraform configuration for AWS infrastructure.

It includes:
- S3 and DynamoDB for Terraform state storage and locking
- VPC with public and private subnets
- ECR repository for Docker images

### Project Structure

- `modules/s3-backend` - creates S3 bucket and DynamoDB table for Terraform backend
- `modules/vpc` - creates VPC, subnets, internet gateway, NAT gateway, and route tables
- `modules/ecr` - creates ECR repository and repository policy

### Commands

terraform init
terraform plan
terraform apply
terraform destroy