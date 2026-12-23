locals {
  
  security_services_project_id = "aws_organizations_policy.protect_security_services.id"
  iam_services_project_id = "aws_organizations_policy.protect_security_iam_services.id"
  security_target_id = ["aws_organizations_organizational_unit.security.id", "aws_organizations_organizational_unit.workloads.id", "aws_organizations_organizational_unit.infrastructure.id"]
}

resource "aws_organizations_policy" "protect_security_iam_services" {
  name        = "protect-security-iam-services"
  description = "Restricts IAM and Identity Center changes to approved admin roles"
  type        = "SERVICE_CONTROL_POLICY"

  content = jsonencode({
    Version = "2012-10-17"
    Statement = [
          
      {
        Sid = "ProtectIAM"
        Effect = "Deny"
        Action = [
          "iam:DeleteRole",
          "iam:DeleteRolePolicy",
          "iam:DeleteUser",
          "iam:DeleteUserPolicy",
          "iam:DeleteGroup",
          "iam:DeleteGroupPolicy",
          "iam:AddUserToGroup",
          "iam:RemoveUserFromGroup",
          "iam:AttachGroupPolicy",
          "iam:AttachRolePolicy",
          "iam:AttachUserPolicy",
          "iam:CreateAccessKey",
          "iam:CreateAccountAlias",
          "iam:CreateGroup",
          "iam:CreateInstanceProfile",
          "iam:CreateRole",
          "iam:CreateUser",
          "iam:DeleteAccessKey",
          "iam:CreatePolicy",
          "iam:DetachGroupPolicy",
          "iam:DetachRolePolicy",
          # Identity Center: only takes effect in a delegated-admin member account (SCPs never apply to the management account)
          "sso:CreatePermissionSet",
          "sso:DeletePermissionSet",
          "sso:UpdatePermissionSet",
          "sso:AttachManagedPolicyToPermissionSet",
          "sso:DetachManagedPolicyFromPermissionSet",
          "sso:AttachCustomerManagedPolicyReferenceToPermissionSet",
          "sso:DetachCustomerManagedPolicyReferenceFromPermissionSet",
          "sso:PutInlinePolicyToPermissionSet",
          "sso:DeleteInlinePolicyFromPermissionSet",
          "sso:PutPermissionsBoundaryToPermissionSet",
          "sso:DeletePermissionsBoundaryFromPermissionSet",
          "sso:ProvisionPermissionSet",
          "sso:CreateAccountAssignment",
          "sso:DeleteAccountAssignment",
          "identitystore:CreateUser",
          "identitystore:DeleteUser",
          "identitystore:UpdateUser",
          "identitystore:CreateGroup",
          "identitystore:DeleteGroup",
          "identitystore:UpdateGroup",
          "identitystore:CreateGroupMembership",
          "identitystore:DeleteGroupMembership",
        ]
        Resource = "*"
        Condition = {
          ArnNotLike = {
            "aws:PrincipalArn" = [
              "arn:aws:iam::*:role/OrganizationAccountAccessRole",
              "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role", #need to add the role of security admin role and IAM arn
            ]
          },
          "StringEquals" = {
              "aws:PrincipalAccount" = ["742319852468", "486967175815", "623575490692", "274433315339", "316805060653"]
            }
          }
        }
      
    ]
  })
}

resource "aws_organizations_policy_attachment" "protect_services_security_iam_ou" {
  for_each = toset(local.security_target_id)
  policy_id = local.iam_services_project_id
  target_id = each.value
}