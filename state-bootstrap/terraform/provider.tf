
provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "AWS-Three-Pipeline-DevOps"
      Environment = "State-Management"
      ManagedBy   = "Terraform"
    }
  }
}
