
terraform {
  backend "s3" {
    bucket       = "vaishnavi-three-pipeline-tfstate-324464329126"
    key          = "state-bootstrap/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
