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

# Organizational units
# resource "aws_organizations_organizational_unit" "security" {
#   name      = "Security"
#   parent_id = aws_organizations_organization.org_shopverse.roots[0].id
# }

resource "aws_organizations_organizational_unit" "infrastructure" {
  name      = "Infrastructure"
  parent_id = aws_organizations_organization.org_shopverse.roots[0].id
}

# resource "aws_organizations_organizational_unit" "workloads" {
#   name      = "Workloads"
#   parent_id = aws_organizations_organization.org_shopverse.roots[0].id
# }