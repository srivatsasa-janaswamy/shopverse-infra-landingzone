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

variable "admin_users_display_names" {
  description = "List of admin users for the AWS Organization."
  type        = map(string)
  default     = {
    "Eswara Sandeep" = "eswarajsandeep"
    "Srivatsasa J"   = "srivatsasa080390+shopverse_1"
  }
}



variable "admin_users_emails" {
  description = "Email addresses for admin users in the AWS Organization."
  type        = map(string)
  default     = {
    "Eswara Sandeep" = "eswarajsaandeep@outlook.com"
    "Srivatsasa J"   = "srivatsasa080390+shopverse_2"
  }
}