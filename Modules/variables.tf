variable "aws_region" {
  description = "The AWS region where resources will be deployed."
  type        = string
  default     = "us-east-1"
}

variable "securitymail" {
  description = "The email address for the security/audit account."
  type        = string
  default     = "srivatsasa080390+security@gmail.com"
}

variable "loggingmail" {
  description = "The email address for the log archive account."
  type        = string
  default     = "srivatsasa080390+logsaccount@gmail.com"
}

variable "sharedmail" {
  description = "The email address for the shared services account."
  type        = string
  default     = "srivatsasa080390+sharedservices@gmail.com"
}

variable "devmail" {
  description = "The email address for the development account."
  type        = string
  default     = "srivatsasa080390+dev@gmail.com"
}

variable "prodmail" {
  description = "The email address for the production account."
  type        = string
  default     = "srivatsasa080390+prod@gmail.com"
}




variable "delegated_admin_account_id" {
  description = "The account ID of the delegated administrator for security/audit."
  type        = string
  default     = "623575490692"
}

variable "delegated_account_service_principal" {
  description = "The service principal for the delegated administrator account."
  type        = list(string)
  default     = ["sso.amazonaws.com"]
}


variable "mgmt_admin_users_display_names" {
  description = "List of admin users for the AWS Organization."
  type        = map(string)
  default     = {
    "Eswara Sandeep" = "eswarajsandeep_CHIEF"
    "Srivatsasa J"   = "srivatsasa080390+CEO"
    "Srivatsasa Janaswamy" = "srivatsasa080390+CTO"
  }
}



variable "mgmt_admin_users_emails" {
  description = "Email addresses for admin users in the AWS Organization."
  type        = map(string)
  default     = {
    "Eswara Sandeep" = "jsandeepe+chief@gmail.com"
    "Srivatsasa J"   = "srivatsasa080390+ceo@gmail.com"
    "Srivatsasa Janaswamy" = "srivatsasa080390+cto@gmail.com"
  }
}

variable "github_repo" {
  description = "The GitHub repository for the Terraform code."
  type        = string
  default     = "srivatsasa-janaswamy@366362613/shopverse-infra-landingzone@1487130566"
  
}

variable "iam_role_name_oidc" {
  description = "The name of the IAM role for OIDC."
  type        = string
  default     = "ShopVerseinfraTerraformOIDCRole"
}

variable "aws-platform-github-repo" {
  description = "The GitHub repository for the AWS platform code."
  type        = string
  default     = "repo:srivatsasa-janaswamy@366362613/aws-platform@1514836715"
}