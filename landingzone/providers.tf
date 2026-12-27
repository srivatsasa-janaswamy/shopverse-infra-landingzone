terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket = "landing-zone-terraform-backup-023191570853-us-east-1-an"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = var.aws_region
}

# provider "aws" {
#   alias  = "security"
#   region = "us-east-1" # Use your primary region

#   assume_role {
#     role_arn = "arn:aws:iam::486967175815:role/OrganizationAccountAccessRole"
#   }
# }