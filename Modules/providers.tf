terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# provider "aws" {
#   alias  = "security"
#   region = "us-east-1" # Use your primary region

#   assume_role {
#     role_arn = "arn:aws:iam::${var.delegated_admin_account_id}:role/OrganizationAccountAccessRole"
#   }
# }
