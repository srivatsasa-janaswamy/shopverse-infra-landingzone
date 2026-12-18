# Security/Audit account for centralized security tools
resource "aws_organizations_account" "security" {
  name      = "security-audit"
  email     = var.securitymail
  parent_id = aws_organizations_organizational_unit.security.id
  role_name = "OrganizationAccountAccessRole"

  lifecycle {
    ignore_changes = [role_name]
  }
}

# Log archive account for centralized logging
resource "aws_organizations_account" "log_archive" {
  name      = "log-archive"
  email     = var.loggingmail
  parent_id = aws_organizations_organizational_unit.security.id
  role_name = "OrganizationAccountAccessRole"
}

# Shared services / networking account
resource "aws_organizations_account" "shared_services" {
  name      = "shared-services"
  email     = var.sharedmail
  parent_id = aws_organizations_organizational_unit.infrastructure.id
  role_name = "OrganizationAccountAccessRole"
}

# Shared services / networking account
resource "aws_organizations_account" "dev_account" {
  name      = "dev-account"
  email     = var.devmail
  parent_id = aws_organizations_organizational_unit.workloads.id
  role_name = "OrganizationAccountAccessRole"
}

# Shared services / networking account
resource "aws_organizations_account" "prod_account" {
  name      = "prod-account"
  email     = var.prodmail
  parent_id = aws_organizations_organizational_unit.workloads.id
  role_name = "OrganizationAccountAccessRole"
}