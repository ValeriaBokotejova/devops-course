# Lesson DB Module: Flexible Terraform RDS Module

## Overview

This project contains a reusable Terraform module for creating either:

- a regular AWS RDS database instance
- an Amazon Aurora cluster

The database type is controlled by the `use_aurora` variable.

## Features

The module creates:

- DB Subnet Group
- Security Group
- DB Parameter Group or Aurora Cluster Parameter Group
- RDS instance or Aurora cluster with writer instance

## Example: Regular RDS

```hcl
module "rds" {
  source = "./modules/rds"

  name       = "lesson-db"
  use_aurora = false

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnet_ids

  engine                 = "postgres"
  engine_version         = "16.3"
  parameter_group_family = "postgres16"
  instance_class         = "db.t3.micro"

  database_name = "appdb"
  username      = "adminuser"
  password      = "ChangeMe12345!"
}
```

**Example: Aurora**

```
module "rds" {
  source = "./modules/rds"

  name       = "lesson-aurora"
  use_aurora = true

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnet_ids

  engine                 = "aurora-postgresql"
  engine_version         = "16.3"
  parameter_group_family = "aurora-postgresql16"
  instance_class         = "db.t3.medium"

  database_name = "appdb"
  username      = "adminuser"
  password      = "ChangeMe12345!"
}
```


### Main Variables

| Variable         | Description                                            |
| ---------------- | ------------------------------------------------------ |
| `use_aurora`     | If true, creates Aurora. If false, creates regular RDS |
| `engine`         | Database engine                                        |
| `engine_version` | Database engine version                                |
| `instance_class` | Database instance class                                |
| `multi_az`       | Enables Multi-AZ for regular RDS                       |
| `vpc_id`         | VPC ID                                                 |
| `subnet_ids`     | Private subnet IDs                                     |
| `database_name`  | Initial database name                                  |
| `username`       | Master username                                        |
| `password`       | Master password                                        |


### Terraform Commands

```
terraform init
terraform validate
terraform plan
```

**Apply only if you want to create real AWS resources:**

```
terraform apply
```

### Cleanup

```
terraform destroy
```

### Cost Warning

RDS and Aurora are paid AWS services. To avoid unnecessary costs, this homework can be validated with terraform validate and terraform plan before running terraform apply.