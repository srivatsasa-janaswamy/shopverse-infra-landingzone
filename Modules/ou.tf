# Organizational units
resource "aws_organizations_organizational_unit" "security" {
  name      = "Security"
  parent_id = aws_organizations_organization.org_shopverse.roots[0].id
}

module "iam_scp" {
  source = "./scp"
  target_id = aws_organizations_organization.org_shopverse.roots[0].id
}


resource "aws_organizations_organizational_unit" "infrastructure" {
  name      = "Infrastructure"
  parent_id = aws_organizations_organization.org_shopverse.roots[0].id
}

resource "aws_organizations_organizational_unit" "workloads" {
  name      = "Workloads"
  parent_id = aws_organizations_organization.org_shopverse.roots[0].id
}

