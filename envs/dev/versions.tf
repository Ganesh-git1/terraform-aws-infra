terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Remote state is added later with a real S3 bucket and DynamoDB lock table.
  # backend "s3" {}
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "gitops-cicd-platform"
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}
