# Backend
terraform {
  backend "s3" {
    bucket  = "s3-sidcloud-bucket9098-007-vpc"
    key     = "terraform/state/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true
  }
}

