locals {

  target_id = var.target_id
}

# Prevent any account from leaving the organization
resource "aws_organizations_policy" "deny_leave_org" {
  name        = "deny-leave-organization"
  description = "Prevents accounts from leaving the AWS Organization"
  type        = "SERVICE_CONTROL_POLICY"

  content = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "DenyLeaveOrganization"
        Effect   = "Deny"
        Action   = "organizations:LeaveOrganization"
        Resource = "*"
      }
    ]
  })
}


#Deny unapproved regions

data "aws_iam_policy_document" "deny_unapproved_regions" {
  statement {
    sid    = "DenyUnapprovedRegions"
    effect = "Deny"

    not_actions = [
      "iam:*",
      "sts:*",
      "organizations:*",
      "account:*",
      "cloudfront:*",
      "route53:*",
      "route53domains:*",
      "waf:*",
      "support:*",
      "trustedadvisor:*",
      "health:*",
      "ce:*", # Cost Explorer — global
      "budgets:*",
      "cur:*", # Cost and Usage Reports
      "savingsplans:*",
      "controltower:*",
    ]

    resources = ["*"]

    condition {
      test     = "StringNotEquals"
      variable = "aws:RequestedRegion"
      values   = var.approved_regions
    }
  }
}

resource "aws_organizations_policy" "deny_unapproved_regions" {
  name        = "DenyUnapprovedRegions"
  description = "Prevent resource creation outside approved AWS regions"
  content     = data.aws_iam_policy_document.deny_unapproved_regions.json
  type        = "SERVICE_CONTROL_POLICY"


}

resource "aws_organizations_policy_attachment" "deny_regions_root" {
  policy_id = resource.aws_organizations_policy.deny_unapproved_regions.id
  target_id = local.target_id
}

#Deny console actions from identities without MFA

data "aws_iam_policy_document" "require_mfa" {
  statement {
    sid    = "DenyWithoutMFA"
    effect = "Deny"

    not_actions = [
      "iam:CreateVirtualMFADevice",
      "iam:EnableMFADevice",
      "iam:GetUser",
      "iam:ListMFADevices",
      "iam:ListVirtualMFADevices",
      "iam:ResyncMFADevice",
      "sts:GetSessionToken",
    ]

    resources = ["*"]

    condition {
      test     = "BoolIfExists"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["false"]
    }

    condition {
      test     = "BoolIfExists"
      variable = "aws:ViaAWSService"
      values   = ["false"]
    }

    # Automation roles can't present MFA, so exempt them from this deny
    condition {
      test     = "ArnNotLike"
      variable = "aws:PrincipalArn"
      values = [
        "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role",
        "arn:aws:sts::023191570853:assumed-role/landing_zone_github_oidc_role/*",
        "arn:aws:iam::*:role/OrganizationAccountAccessRole",
        # "arn:aws:sts::*:assumed-role/OrganizationAccountAccessRole/*",
      ]
    }
  }
}

resource "aws_organizations_policy" "require_mfa" {
  name        = "RequireMFA"
  description = "Deny console actions from identities without MFA"
  content     = data.aws_iam_policy_document.require_mfa.json
  type        = "SERVICE_CONTROL_POLICY"
}

resource "aws_organizations_policy_attachment" "require_mfa_root" {
  policy_id = resource.aws_organizations_policy.require_mfa.id
  target_id = local.target_id
}

################### Access Related Services (IAM, Identity Center, etc.) SCPs ####################

resource "aws_organizations_policy" "protect_security_iam_services" {
  name        = "protect-security-iam-services-at-rot-level"
  description = "Restricts IAM and Identity Center changes to approved admin roles"
  type        = "SERVICE_CONTROL_POLICY"

  content = jsonencode({
    Version = "2012-10-17"
    Statement = [

      {
        Sid    = "ProtectIAM"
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
              "arn:aws:iam::*:root",
              "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role",
              "arn:aws:iam::*:role/OrganizationAccountAccessRole" #need to add the role of security admin role and IAM arn
            ]
          }
        }
      }

    ]
  })
}

resource "aws_organizations_policy_attachment" "protect_services_security_iam_ou" {
  policy_id = aws_organizations_policy.protect_security_iam_services.id
  target_id = local.target_id
}