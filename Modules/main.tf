resource "aws_organizations_organization" "org_shopverse" {
  aws_service_access_principals = [
    "cloudtrail.amazonaws.com",
    "config.amazonaws.com",
    "config-multiaccountsetup.amazonaws.com",
    "guardduty.amazonaws.com",
    "securityhub.amazonaws.com",
    "auditmanager.amazonaws.com",
    "detective.amazonaws.com",
    "macie.amazonaws.com",
    "sso.amazonaws.com",
    "servicecatalog.amazonaws.com",
    "account.amazonaws.com",
    "controltower.amazonaws.com",
    "budgets.amazonaws.com",
    "cost-optimization-hub.bcm.amazonaws.com",
    "observability-hub.bcm.amazonaws.com",
  ]

  feature_set = "ALL"
  enabled_policy_types = ["SERVICE_CONTROL_POLICY",
    "TAG_POLICY",
    "BACKUP_POLICY",]
}

