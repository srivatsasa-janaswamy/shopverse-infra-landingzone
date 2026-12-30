module "aws_organization" {
  source = "../Modules"

  aws_region = var.aws_region


  securitymail = var.securitymail
  loggingmail  = var.loggingmail
  sharedmail   = var.sharedmail
}

module "s3_shared_services" {
  providers = {
    aws = aws.security
  }
  source = "terraform-aws-modules/s3-bucket/aws"
  version = "5.17.0"

  bucket = var.shared_services_bucket_name
  acl    = var.shared_services_bucket_acl
  control_object_ownership = true
  object_ownership         = "ObjectWriter"
  versioning = {
    enabled = true
  }

}
