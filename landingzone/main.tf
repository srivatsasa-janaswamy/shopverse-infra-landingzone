module "aws_organization" {
  source = "../Modules"

  aws_region = var.aws_region


  # securitymail = var.securitymail
  # loggingmail  = var.loggingmail
  sharedmail   = var.sharedmail
}