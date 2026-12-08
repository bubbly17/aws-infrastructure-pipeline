variable "aws_region" {
  description = "AWS region where application infrastructure will be created"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name of the DevOps project"
  type        = string
  default     = "three-pipeline-devops"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}