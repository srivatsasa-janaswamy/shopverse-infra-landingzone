# Security/Audit account for centralized security tools
resource "aws_organizations_account" "security" {
  name      = "security-audit"
  email     = "aws-security@${var.securitymail}"
  parent_id = aws_organizations_organizational_unit.security.id
  role_name = "OrganizationAccountAccessRole"

  lifecycle {
    ignore_changes = [role_name]
  }
}

# Log archive account for centralized logging
resource "aws_organizations_account" "log_archive" {
  name      = "log-archive"
  email     = "aws-logs@${var.loggingmail}"
  parent_id = aws_organizations_organizational_unit.security.id
  role_name = "OrganizationAccountAccessRole"
}

# Shared services / networking account
resource "aws_organizations_account" "shared_services" {
  name      = "shared-services"
  email     = "aws-shared@${var.sharedmail}"
  parent_id = aws_organizations_organizational_unit.infrastructure.id
  role_name = "OrganizationAccountAccessRole"
}