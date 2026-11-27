terraform {
  # No backend: the state is local (provision/terraform.tfstate)

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.region
}
