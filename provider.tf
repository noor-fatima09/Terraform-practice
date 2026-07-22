terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.28.0" # Pin to a specific version for stability
    }
  }
}

provider "aws" {
  region = "us-east-2"
}