# AWS Infrastructure Pipeline

## Project Overview

This repository contains an automated AWS infrastructure pipeline built using Jenkins and Terraform.

The pipeline validates Terraform configuration and generates an execution plan to identify infrastructure changes before they are applied.

The goal of this project is to demonstrate Infrastructure as Code (IaC), infrastructure validation, and CI/CD automation using AWS services.

## Technologies Used

- AWS
- Terraform
- Jenkins
- Git and GitHub
- Linux (Ubuntu)

## Pipeline Workflow

The infrastructure pipeline follows these steps:

1. Developer pushes Terraform code to GitHub.
2. Jenkins detects the repository changes.
3. Jenkins checks the required tools.
4. Terraform initializes the working directory.
5. Terraform validates the configuration.
6. Terraform generates an execution plan.
7. Jenkins displays the plan for review.

### Important

This pipeline performs Terraform planning only. Infrastructure changes are not automatically applied.

## AWS Infrastructure

The project uses AWS resources to support the infrastructure automation workflow.

- Amazon EC2 – Hosts the Jenkins server and Java application server.
- Amazon VPC – Provides network isolation.
- Amazon S3 – Stores Terraform remote state.
- AWS IAM – Controls permissions for AWS operations.
- AWS Systems Manager – Enables secure instance management.

## Safety Controls

The infrastructure pipeline includes safety checks to reduce the risk of accidental infrastructure changes.

- Terraform validation checks the configuration for errors.
- Terraform plan previews proposed infrastructure changes.
- The pipeline does not automatically run `terraform apply`.
- A Terraform destruction safety check helps prevent unintended resource deletion.

These controls allow infrastructure changes to be reviewed before execution.


## Repository Structure

```text
aws-infrastructure-pipeline/
├── application/
│   └── terraform/
├── bootstrap/
│   └── terraform/
├── state-bootstrap/
│   └── terraform/
├── Jenkinsfile
├── README.md
└── .gitignore
```

- `application/terraform/` – Terraform configuration for application infrastructure.
- `bootstrap/terraform/` – Terraform configuration for initial AWS setup.
- `state-bootstrap/terraform/` – Terraform configuration for the remote state backend.

## Overall Project Architecture

```mermaid
flowchart TD
    DEV[Developer] --> GH[GitHub Repositories]

    GH --> P1[Jenkins - Infrastructure Pipeline]
    GH --> P2[Jenkins - Configuration Pipeline]
    GH --> P3[Jenkins - Deployment Pipeline]

    P1 --> TF[Terraform]
    TF --> AWS[AWS Infrastructure]

    P2 --> ANS[Ansible]
    ANS --> SSM1[AWS Systems Manager]
    SSM1 --> EC2J[Jenkins EC2 Server]
    SSM1 --> EC2A[Java Application EC2 Server]

    P3 --> DOCKER[Build Docker Image]
    DOCKER --> ECR[Amazon ECR]
    ECR --> SSM2[AWS Systems Manager]
    SSM2 --> EC2A

    EC2A --> APP[Java Microservice]
    APP --> API[API - Port 8080]
```
