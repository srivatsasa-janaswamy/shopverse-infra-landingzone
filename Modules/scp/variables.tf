variable "security_target_id" {
  description = "The target ID for the security SCP."
  type        = list(string)
}

variable "approved_regions" {
  description = "List of AWS regions permitted for workload deployment"
  type        = list(string)
  default     = ["us-east-1", "ap-south-2", "ap-south-1"]
}


# variable "iam_services_project_id" {
#   description = "The project ID for the IAM services SCP."
#   type        = string
# }