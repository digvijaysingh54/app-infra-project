terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Stored in the bucket this stack manages. The bootstrap workflow overrides this
  # with a local backend for the very first run, before the bucket exists.
  backend "s3" {
    bucket       = "digvijay-terraform-state-12345"
    key          = "remotetfmgmt/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-east-1"
}