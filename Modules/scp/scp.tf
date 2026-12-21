# ################################### SCPs at Root Level ###################################


# locals {
  
#   security_services_project_id = "aws_organizations_policy.protect_security_services.id"
#   iam_services_project_id = "aws_organizations_policy.protect_security_iam_services.id"
#   security_target_id = ["aws_organizations_organizational_unit.security.id", "aws_organizations_organizational_unit.workloads.id", "aws_organizations_organizational_unit.infrastructure.id"]
# }

# # Prevent any account from leaving the organization
# resource "aws_organizations_policy" "deny_leave_org" {
#   name        = "deny-leave-organization"
#   description = "Prevents accounts from leaving the AWS Organization"
#   type        = "SERVICE_CONTROL_POLICY"

#   content = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Sid       = "DenyLeaveOrganization"
#         Effect    = "Deny"
#         Action    = "organizations:LeaveOrganization"
#         Resource  = "*"
#       }
#     ]
#   })
# }

# # Deny usage of the root user in member accounts
# resource "aws_organizations_policy" "deny_root_user" {
#   name        = "deny-root-user-actions"
#   description = "Prevents the use of root user credentials in member accounts"
#   type        = "SERVICE_CONTROL_POLICY"

#   content = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Sid       = "DenyRootUserActions"
#         Effect    = "Deny"
#         Action    = "*"
#         Resource  = "*"
#         Condition = {
#           StringLike = {
#             "aws:PrincipalArn" = "arn:aws:iam::*:root"
#           }
#         }
#       }
#     ]
#   })
# }

# #Deny unapproved regions

# data "aws_iam_policy_document" "deny_unapproved_regions" {
#   statement {
#     sid    = "DenyUnapprovedRegions"
#     effect = "Deny"

#     not_actions = [
#       "iam:*",
#       "sts:*",
#       "organizations:*",
#       "account:*",
#       "cloudfront:*",
#       "route53:*",
#       "route53domains:*",
#       "waf:*",
#       "support:*",
#       "trustedadvisor:*",
#       "health:*",
#       "ce:*",               # Cost Explorer — global
#       "budgets:*",
#       "cur:*",              # Cost and Usage Reports
#       "savingsplans:*",
#       "controltower:*",
#     ]

#     resources = ["*"]

#     condition {
#       test     = "StringNotEquals"
#       variable = "aws:RequestedRegion"
#       values   = var.approved_regions
#     }
#   }
# }

# resource "aws_organizations_policy" "deny_unapproved_regions" {
#   name        = "DenyUnapprovedRegions"
#   description = "Prevent resource creation outside approved AWS regions"
#   content     = data.aws_iam_policy_document.deny_unapproved_regions.json
#   type        = "SERVICE_CONTROL_POLICY"

 
# }

# resource "aws_organizations_policy_attachment" "deny_regions_root" {
#     policy_id = resource.aws_organizations_policy.deny_unapproved_regions.id
#     target_id = aws_organizations_organization.org_shopverse.roots[0].id
# }

# #Deny console actions from identities without MFA

# data "aws_iam_policy_document" "require_mfa" {
#   statement {
#     sid    = "DenyWithoutMFA"
#     effect = "Deny"

#     not_actions = [
#       "iam:CreateVirtualMFADevice",
#       "iam:EnableMFADevice",
#       "iam:GetUser",
#       "iam:ListMFADevices",
#       "iam:ListVirtualMFADevices",
#       "iam:ResyncMFADevice",
#       "sts:GetSessionToken",
#     ]

#     resources = ["*"]

#     condition {
#       test     = "BoolIfExists"
#       variable = "aws:MultiFactorAuthPresent"
#       values   = ["false"]
#     }

#     condition {
#       test     = "BoolIfExists"
#       variable = "aws:ViaAWSService"
#       values   = ["false"]
#     }
#   }
# }

# resource "aws_organizations_policy" "require_mfa" {
#   name        = "RequireMFA"
#   description = "Deny console actions from identities without MFA"
#   content     = data.aws_iam_policy_document.require_mfa.json
#   type        = "SERVICE_CONTROL_POLICY"
# }

# resource "aws_organizations_policy_attachment" "require_mfa_root" {
#     policy_id = resource.aws_organizations_policy.require_mfa.id
#     target_id = aws_organizations_organization.org_shopverse.roots[0].id
# }


# # Prevent disabling critical security services
# resource "aws_organizations_policy" "protect_security_services" {
#   name        = "protect-security-services"
#   description = "Prevents disabling CloudTrail, GuardDuty, Config, and SecurityHub"
#   type        = "SERVICE_CONTROL_POLICY"

#   content = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Sid    = "ProtectCloudTrail"
#         Effect = "Deny"
#         Action = [
#           "cloudtrail:StopLogging",
#           "cloudtrail:DeleteTrail",
#         ]
#         Resource = "*"
#         Condition = {
#           ArnNotLike = {
#             "aws:PrincipalArn" = [
#               "arn:aws:iam::*:role/OrganizationAccountAccessRole",
#               "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role", #need to add the role of security admin role arn
#             ]
#           },
#           "StringEquals" = {
#             "aws:PrincipalAccount" = ["742319852468", "486967175815", "623575490692", "274433315339"]
#           }
            
#           }
#         },
#       {
#         Sid    = "ProtectGuardDuty"
#         Effect = "Deny"
#         Action = [
#           "guardduty:DeleteDetector",
#           "guardduty:DisassociateFromMasterAccount",
#         ]
#         Resource = "*"
#         Condition = {
#           ArnNotLike = {
#             "aws:PrincipalArn" = [
#               "arn:aws:iam::*:role/OrganizationAccountAccessRole",
#               "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role", #need to add the role of security admin role arn
#             ]
#           },
#             "StringEquals" = {
#               "aws:PrincipalAccount" = ["742319852468", "486967175815", "623575490692", "274433315339"]
#             }
#           }
#         },
#       {
#         Sid    = "ProtectConfig"
#         Effect = "Deny"
#         Action = [
#           "config:StopConfigurationRecorder",
#           "config:DeleteConfigurationRecorder",
#         ]
#         Resource = "*"
#         Condition = {
#           ArnNotLike = {
#             "aws:PrincipalArn" = [
#               "arn:aws:iam::*:role/OrganizationAccountAccessRole",
#               "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role", #need to add the role of security admin role arn
#             ]
#           }
       
#           "StringEquals" = {
#             "aws:PrincipalAccount" = ["742319852468", "486967175815", "623575490692", "274433315339"]
#           }
            
#                     }
#         },
      
#         {
#         Sid    = "ProtectSecurityHub"
#         Effect = "Deny"
#         Action = [
#           "securityhub:DisableSecurityHub",
#           "securityhub:DeleteMembers",
          
#         ]
#         Resource = "*"
#         Condition = {
#           ArnNotLike = {
#             "aws:PrincipalArn" = [
#               "arn:aws:iam::*:role/OrganizationAccountAccessRole",
#               "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role", #need to add the role of security admin role arn
#             ]
#           },
#           "StringEquals" = {
#               "aws:PrincipalAccount" = ["742319852468", "486967175815", "623575490692", "274433315339"]
#             }
#           }
#         },
      
#       {
#         Sid = "ProtectKMS"
#         Effect = "Deny"
#         Action = [
#           "kms:ScheduleKeyDeletion",
#           "kms:DisableKeyRotation",
#           "kms:DisableKey",
#           "kms:PutKeyPolicy",
#         ]
#         Condition = {
#           ArnNotLike = {
#             "aws:PrincipalArn" = [
#               "arn:aws:iam::*:role/OrganizationAccountAccessRole",
#               "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role", #need to add the role of security admin role arn
#             ]
#           },
#           "StringEquals" = {
#               "aws:PrincipalAccount" = ["742319852468", "486967175815", "623575490692", "274433315339"]
#             }
#           }
#         },
#       {
#         Sid = "ProtectLogGroups"
#         Effect = "Deny"
#         Action = [
#           "logs:DeleteLogGroup",
#           "logs:PutRetentionPolicy",
#           "logs:DeleteSubscriptionFilter",
#         ]
#         Condition = {
#           ArnNotLike = {
#             "aws:PrincipalArn" = [
#               "arn:aws:iam::*:role/OrganizationAccountAccessRole",
#               "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role", #need to add the role of security admin role arn
#             ]
#           },
#           "StringEquals" = {
#               "aws:PrincipalAccount" = ["742319852468", "486967175815", "623575490692", "274433315339"]
#             }
#           }
        
#       },
#       {
#         Sid = "ProtectS3Buckets"
#         Effect = "Deny"
#         Action = [
#           "s3:DeleteBucket",
#           "s3:DeleteObject",
#           "s3:DeleteObjectVersion",
#           "s3:PutBucketPolicy",
#           "s3:DeleteBucketPolicy",
#           "s3:PutLifecycleConfiguration",
#           "s3:PutBucketVersioning",
#           "s3:PutBucketObjectLockConfiguration",
#         ]
#         Resource = "*"
#         Condition = {
#           ArnNotLike = {
#             "aws:PrincipalArn" = [
#               "arn:aws:iam::*:role/OrganizationAccountAccessRole",
#               "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role", #need to add the role of security admin role arn
#             ]
#           },
#             "StringEquals" = {
#               "aws:PrincipalAccount" = ["742319852468", "486967175815", "623575490692", "274433315339"]
#             }
#           }
#         },
      
#       {
#         Sid = "ProtectIAM"
#         Effect = "Deny"
#         Action = [
#           "iam:DeleteRole",
#           "iam:DeleteRolePolicy",
#           "iam:DeleteUser",
#           "iam:DeleteUserPolicy",
#           "iam:DeleteGroup",
#           "iam:DeleteGroupPolicy",
#           "iam:AddUserToGroup",
#           "iam:RemoveUserFromGroup",
#           "iam:AttachGroupPolicy",
#           "iam:AttachRolePolicy",
#           "iam:AttachUserPolicy",
#           "iam:CreateAccessKey",
#           "iam:CreateAccountAlias",
#           "iam:CreateGroup",
#           "iam:CreateInstanceProfile",
#           "iam:CreateRole",
#           "iam:CreateUser",
#           "iam:DeleteAccessKey",
#           "iam:CreatePolicy",
#           "iam:DeleteRole",
#           "iam:DetachGroupPolicy",
#           "iam:DetachRolePolicy",
#         ]
#         Resource = "*"
#         Condition = {
#           ArnNotLike = {
#             "aws:PrincipalArn" = [
#               "arn:aws:iam::*:role/OrganizationAccountAccessRole",
#               "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role", #need to add the role of security admin role and IAM arn
#             ]
#           },
#           "StringEquals" = {
#               "aws:PrincipalAccount" = ["742319852468", "486967175815", "623575490692", "274433315339", "316805060653"]
#             }
#           }
#         }
      
#     ]
#   })
# }

# #Attach the policies to the root of the organization
# resource "aws_organizations_policy_attachment" "deny_leave_org_root" {
#   policy_id = aws_organizations_policy.deny_leave_org.id
#   target_id = aws_organizations_organization.org_shopverse.roots[0].id
# }

# resource "aws_organizations_policy_attachment" "deny_root_user_root" {
#   policy_id = aws_organizations_policy.deny_root_user.id
#   target_id = aws_organizations_organization.org_shopverse.roots[0].id
# }

# resource "aws_organizations_policy_attachment" "protect_services_security_ou" {
#   for_each = toset(local.security_target_id)
#   policy_id = local.security_services_project_id
#   target_id = each.value
# }

# # resource "aws_organizations_policy_attachment" "protect_security_services_workloads_ou" {
# #   for_each = toset(local.security_services_project_id)
# #   policy_id = local.security_services_project_id
# #   target_id = aws_organizations_organizational_unit.workloads.id
# # }

# # resource "aws_organizations_policy_attachment" "protect_security_services_infra_ou" {
# #   for_each = toset(local.security_services_project_id)
# #   policy_id = local.security_services_project_id
# #   target_id = aws_organizations_organizational_unit.infrastructure.id
# # }



# ################################### SCPs at workloads OU Level ###################################

# # Limit which services sandbox accounts can use
# resource "aws_organizations_policy" "ou_restrictions" {
#   name        = "ou-service-restrictions"
#   description = "Restricts expensive or sensitive services in workload OUs"
#   type        = "SERVICE_CONTROL_POLICY"

#   content = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Sid    = "DenyExpensiveServices"
#         Effect = "Deny"
#         Action = [
#           "redshift:*",
#           "emr:*",
#           "es:*",
#           "dms:*",
#           "directconnect:*",
#         ]
#         Resource = "*"
#       },
#       {
#         Sid    = "DenyLargeInstances"
#         Effect = "Deny"
#         Action = "ec2:RunInstances"
#         Resource = "arn:aws:ec2:*:*:instance/*"
#         Condition = {
#           "ForAnyValue:StringLike" = {
#             "ec2:InstanceType" = [
#               "*.8xlarge",
#               "*.12xlarge",
#               "*.16xlarge",
#               "*.24xlarge",
#               "*.metal",
#               "p3.*",
#               "p4.*",
#               "x1.*",
#             ]
#           }
#         }
#       },
#       {
#         Sid    = "DenyDeletionofCriticalResources"
#         Effect = "Deny"
#         Action = [
#                  "ec2:Delete*",
#                  "s3:Delete*",
#                  "rds:Delete*",
#                  "lambda:Delete*",
#                  "cloudformation:Delete*",
#                  "iam:Delete*",
#                  "kms:Delete*",
#                  "dynamodb:Delete*",
#                  "sqs:Delete*",
#                  "sns:Delete*",
#                  "apigateway:Delete*",
#                  "cloudwatch:Delete*",
#                  "logs:Delete*",
#                  "elasticache:Delete*",
#                  "redshift:Delete*",
#                  "emr:Delete*",
#                  "es:Delete*",
#         ]
#         Resource = "*"
#         Condition = {
#             "ArnNotLike" = {
#                 "aws:PrincipalArn" = [
#                                 "arn:aws:iam::*:role/OrganizationAccountAccessRole",
#                                 "arn:aws:iam::023191570853:role/landing_zone_github_oidc_role"] 
#             },
#             "StringEquals" = {
#               "aws:PrincipalAccount" = ["274433315339", "623575490692"]
#             }            
          
#         }
#       }
#     ]
#   })
# }

# resource "aws_organizations_policy_attachment" "deny_root_user_workloads" {
#   policy_id = aws_organizations_policy.ou_restrictions.id
#   target_id = aws_organizations_organizational_unit.workloads.id
# }

# resource "aws_organizations_policy_attachment" "deny_root_user_infra" {
#   policy_id = aws_organizations_policy.ou_restrictions.id
#   target_id = aws_organizations_organizational_unit.infrastructure.id
# }


