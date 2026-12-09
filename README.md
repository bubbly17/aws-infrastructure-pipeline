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
├── bootstrap/
├── state-bootstrap/
├── Jenkinsfile
└── .gitignore