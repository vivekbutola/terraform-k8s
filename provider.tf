terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  # Using local state for speed today. Real production practice: an S3
  # backend + DynamoDB lock table, so state is shared/safe across a team.
  # Worth saying this out loud if asked "where's your state stored" -
  # local state is a known shortcut, not something to pretend is best practice.
}

provider "aws" {
  region = var.aws_region
}
