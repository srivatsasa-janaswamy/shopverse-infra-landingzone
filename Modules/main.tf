resource "aws_organizations_organization" "org_shopverse" {
  aws_service_access_principals = [
    "cloudtrail.amazonaws.com",
    "config.amazonaws.com",
    "sso.amazonaws.com",
    "guardduty.amazonaws.com",
    "securityhub.amazonaws.com",
    "observabilityadmin.amazonaws.com",
    "servicecatalog.amazonaws.com",
    "backup.amazonaws.com",
  ]

  feature_set = "ALL"
  enabled_policy_types = ["SERVICE_CONTROL_POLICY"]
}
