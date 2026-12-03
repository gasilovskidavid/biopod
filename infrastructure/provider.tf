terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.4"
    }
  }

  # Bucket/table come from infrastructure/bootstrap's outputs (state_bucket_name,
  # lock_table_name) — fill in the real bucket name below, then run
  # `terraform init -migrate-state` once to copy any existing local state over.
  backend "s3" {
    bucket         = "biopod-tfstate-<ACCOUNT_ID>"
    key            = "biopod/terraform.tfstate"
    region         = "eu-west-3"
    dynamodb_table = "biopod-terraform-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region
}

data "aws_caller_identity" "current" {}