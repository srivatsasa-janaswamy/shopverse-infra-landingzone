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

variable "shared_services_bucket_name" {
  description = "The name of the S3 bucket for shared services."
  type        = string
  default     = "shopverse-shared-services-bucket"
}

variable "shared_services_bucket_acl" {
  description = "The ACL for the S3 bucket for shared services."
  type        = string
  default     = "private"
}