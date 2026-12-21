resource "aws_servicecatalog_organizations_access" "shopverse" {
  enabled = "true"
}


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
    "cost-optimization-hub.bcm.amazonaws.com",
    "observabilityadmin.amazonaws.com",
    "enableawsserviceaccess.amazonaws.com",
  ]

  feature_set = "ALL"
  enabled_policy_types = ["SERVICE_CONTROL_POLICY",
    "TAG_POLICY",
    "BACKUP_POLICY",
    "S3_POLICY",
    "RESOURCE_CONTROL_POLICY",
    "NETWORK_SECURITY_DIRECTOR_POLICY",
    "GUARDDUTY_POLICY",
    "SECURITYHUB_POLICY"]
  }

