module "aws_organization" {
  source = "../Modules"

  aws_region = var.aws_region
}

module "core_accounts" {
  source = "../Modules"

  securitymail = var.securitymail
  loggingmail  = var.loggingmail
  sharedmail   = var.sharedmail
}