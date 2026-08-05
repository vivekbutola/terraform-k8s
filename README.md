# Terraform AWS Infrastructure for Amazon EKS Platform

[![Terraform](https://img.shields.io/badge/Terraform-v1.x-623CE4?logo=terraform)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws)](https://aws.amazon.com/)
[![Amazon EKS](https://img.shields.io/badge/Kubernetes-Amazon%20EKS-326CE5?logo=kubernetes)](https://aws.amazon.com/eks/)
[![Amazon ECR](https://img.shields.io/badge/Amazon-ECR-FF9900?logo=amazonaws)](https://aws.amazon.com/ecr/)

## Overview

This repository contains the Infrastructure as Code (IaC) required to provision a production-style AWS infrastructure for deploying containerized applications on Amazon Elastic Kubernetes Service (EKS).

The infrastructure is managed using Terraform, enabling repeatable, version-controlled, and automated deployments. Official Terraform AWS modules are used to provision networking and Kubernetes infrastructure while native Terraform resources are used to create Amazon Elastic Container Registry (ECR) repositories and lifecycle policies.

The project demonstrates cloud infrastructure provisioning following modern DevOps practices and serves as the infrastructure foundation for a Kubernetes-based application deployment.

---

# Architecture

```
                        Internet
                            │
                    Application Load Balancer
                            │
                    Amazon EKS Cluster
                 ┌──────────┴──────────┐
                 │                     │
            Worker Node          Worker Node
                 │                     │
        Kubernetes Applications (Pods)
                 │
                 │
            Amazon ECR
        (Container Images)

                 │
             Terraform
        (Infrastructure Provisioning)

                 │
            Amazon VPC
      Public & Private Subnets
```

---

# AWS Services Used

| AWS Service | Purpose |
|-------------|---------|
| Amazon VPC | Creates an isolated networking environment |
| Amazon EKS | Managed Kubernetes Cluster |
| Amazon ECR | Stores Docker container images |
| IAM | Cluster and worker node permissions |
| Security Groups | Controls inbound and outbound traffic |
| Public & Private Subnets | Secure network segmentation |
| Internet Gateway | Internet connectivity for public resources |

---

# Infrastructure Components

The Terraform configuration provisions the following infrastructure:

- Amazon Virtual Private Cloud (VPC)
- Public and Private Subnets
- Internet Gateway
- Route Tables
- Amazon Elastic Kubernetes Service (EKS)
- Managed Node Group
- Amazon Elastic Container Registry (ECR)
- ECR Lifecycle Policy
- IAM Roles required for EKS
- Security Groups
- Networking components required for Kubernetes workloads

---

# Terraform Modules

This project utilizes the official Terraform AWS community modules for infrastructure provisioning.

### VPC Module

```
terraform-aws-modules/vpc/aws
```

Responsible for:

- VPC creation
- Public Subnets
- Private Subnets
- NAT Gateway
- Route Tables
- Internet Gateway

---

### Amazon EKS Module

```
terraform-aws-modules/eks/aws
```

Responsible for:

- EKS Cluster
- Managed Node Groups
- IAM Roles
- Kubernetes Networking
- Cluster Security Configuration

---

# Native Terraform Resources

The following AWS resources are created using native Terraform resources.

- Amazon ECR Repository
- Amazon ECR Lifecycle Policy

Multiple ECR repositories are created to store Docker images for different application components.

---

# Repository Structure

```
terraform-k8s/

├── provider.tf
├── variables.tf
├── outputs.tf
├── vpc.tf
├── eks.tf
├── ecr.tf
├── .gitignore
└── README.md
```

---

# Deployment Workflow

```
Developer

        │

terraform init

        │

terraform plan

        │

terraform apply

        │

Provision AWS Infrastructure

        │

Create Amazon VPC

        │

Provision Amazon EKS

        │

Create Amazon ECR

        │

Configure kubectl

        │

Deploy Kubernetes Workloads
```

---

# Prerequisites

Before provisioning the infrastructure ensure the following tools are installed.

- Terraform
- AWS CLI
- kubectl
- Git

AWS credentials should be configured using the AWS CLI.

```
aws configure
```

---

# Deployment

Initialize Terraform.

```bash
terraform init
```

Review the execution plan.

```bash
terraform plan
```

Provision the infrastructure.

```bash
terraform apply
```

Destroy the infrastructure.

```bash
terraform destroy
```

---

# Outputs

After successful deployment Terraform provides outputs such as:

- Amazon EKS Cluster Name
- Kubernetes configuration command
- Amazon ECR Repository URLs

These outputs can be used to configure kubectl and push Docker images to Amazon ECR.

---

# DevOps Practices

This project demonstrates:

- Infrastructure as Code (IaC)
- Version Controlled Infrastructure
- Automated Infrastructure Provisioning
- Cloud Native Architecture
- Kubernetes Infrastructure
- Production-style AWS Networking
- Container Registry Management
- Reusable Infrastructure Modules

---

# Future Enhancements

The following improvements can be added in future iterations.

- Remote State using Amazon S3
- State Locking using DynamoDB
- Multi-Environment Support (Dev, UAT, Production)
- GitHub Actions for Terraform Automation
- Terraform Module Separation
- Monitoring using Prometheus and Grafana
- Security Scanning using Checkov
- Cost Estimation using Infracost

---

# Technologies Used

- Terraform
- Amazon Web Services (AWS)
- Amazon EKS
- Amazon ECR
- Kubernetes
- Docker
- Infrastructure as Code (IaC)

---

# Author

**Vivek Butola**

DevOps Engineer | AWS | Kubernetes | Terraform | GitOps | CI/CD

GitHub: https://github.com/vivekbutola
