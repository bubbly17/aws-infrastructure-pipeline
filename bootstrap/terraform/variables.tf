
variable "project_name" {
  description = "Name of the DevOps project"
  type        = string
  default     = "three-pipeline-devops"
}

variable "vpc_cidr" {
  description = "CIDR block for the management VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the Jenkins public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_zone" {
  description = "Availability Zone for the management subnet"
  type        = string
  default     = "ap-south-1a"
}

variable "instance_type" {
  description = "EC2 instance type for Jenkins"
  type        = string
  default     = "c7i-flex.large"
}

variable "allowed_ssh_cidr" {
  description = "Your public IP address in CIDR notation for SSH access"
  type        = string
}

variable "allowed_jenkins_cidr" {
  description = "Your public IP address in CIDR notation for Jenkins UI access"
  type        = string
}

variable "ansible_transfer_bucket_name" {
  description = "S3 bucket for Ansible SSM file transfers"
  type        = string
  default     = "vaishnavi-ansible-ssm-transfer-324464329126"
}