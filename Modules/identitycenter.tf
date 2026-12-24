data "aws_ssoadmin_instances" "shopverse_identity_data" {}


########## Identity store user and group creation for management people using Identity Center (SSO) ##########



locals {
  sso_instance_arn  = tolist(data.aws_ssoadmin_instances.shopverse_identity_data.arns)[0]
  identity_store_id = tolist(data.aws_ssoadmin_instances.shopverse_identity_data.identity_store_ids)[0]

#   # Better: reference aws_organizations_account.<name>.id from your org code
#   shopverse_accounts = {
#     mgmt  = "023191570853"
#     shared_services = "623575490692"
  }


################### Admin Users and Groups for management account using Identity Center (SSO) ####################


resource "aws_identitystore_group" "shopverse__mgmt_admin_group" {
  identity_store_id = local.identity_store_id
  display_name      = "shopverse_mgmt_admin_group"
  description       = "shopverseGroup for admin access to management accounts in AWS resources"
}

resource "aws_identitystore_user" "shopverse_mgmt_admin_users" {
  identity_store_id = local.identity_store_id
  for_each = var.mgmt_admin_users_display_names
  display_name = each.key
  user_name = each.value

  emails {
    value   = var.mgmt_admin_users_emails[each.key]
    type    = "work"
    primary = true
  }

  name {
    given_name  = element(split(" ", trimspace(each.key)), 0)
    family_name = try(element(split(" ", trimspace(each.key)), length(split(" ", trimspace(each.key))) - 1), element(split(" ", trimspace(each.key)), 0))
  }
}

resource "aws_identitystore_group_membership" "shopverse_group_membership" {
  for_each = var.mgmt_admin_users_display_names
  identity_store_id = local.identity_store_id
  group_id          = aws_identitystore_group.shopverse_mgmt_admin_group.group_id
  member_id         = aws_identitystore_user.shopverse_mgmt_admin_users[each.key].user_id
}


# # resource "aws_identitystore_user" "shopverse_user" {
# #   identity_store_id = local.identity_store_id
# #   display_name      = "Srivatsasa Janaswamy"
# #   user_name         = "srivatsasa080390+shopverse"

# #   emails {
# #     value = "srivatsasa080390+shopverse@gmail.com"
# #   }

# #   name {
# #     family_name = "Janaswamy"
# #     given_name  = "Srivatsasa"
# #   }
# # }

# resource "aws_identitystore_user" "shopverse_admin_users" {
#   identity_store_id = local.identity_store_id
#   for_each = var.admin_users_display_names
#   display_name = each.key
#   user_name = each.value

#   emails {
#     value   = var.admin_users_emails[each.key]
#     type    = "work"
#     primary = true
#   }

#   name {
#     given_name  = element(split(" ", trimspace(each.key)), 0)
#     family_name = try(element(split(" ", trimspace(each.key)), length(split(" ", trimspace(each.key))) - 1), element(split(" ", trimspace(each.key)), 0))
#   }
# }
# resource "aws_identitystore_group" "shopverse_group" {
#   identity_store_id = local.identity_store_id
#   display_name      = "shopversegroup"
#   description       = "shopverseGroup for managing access to AWS resources"
# }

# resource "aws_identitystore_group_membership" "shopverse_group_membership" {
#   for_each = var.admin_users_display_names
#   identity_store_id = local.identity_store_id
#   group_id          = aws_identitystore_group.shopverse_group.group_id
#   member_id         = aws_identitystore_user.shopverse_admin_users[each.key].user_id
# }


# resource "aws_ssoadmin_permission_set" "admin" {
#   name             = "ShopVerseAdmin"
#   description      = "Administrator access"
#   instance_arn     = local.sso_instance_arn
#   session_duration = "PT4H"
# }


# resource "aws_ssoadmin_managed_policy_attachment" "admin" {
#   instance_arn       = local.sso_instance_arn
#   permission_set_arn = aws_ssoadmin_permission_set.admin.arn
#   managed_policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
# }

# # --- The piece that was missing: group + permission set + account ---
# resource "aws_ssoadmin_account_assignment" "admins" {
#   for_each = local.shopverse_accounts

#   instance_arn       = local.sso_instance_arn
#   permission_set_arn = aws_ssoadmin_permission_set.admin.arn

#   principal_type = "GROUP"
#   principal_id   = aws_identitystore_group.shopverse_group.group_id

#   target_type = "AWS_ACCOUNT"
#   target_id   = each.value

#   depends_on = [aws_ssoadmin_managed_policy_attachment.admin]
# }

