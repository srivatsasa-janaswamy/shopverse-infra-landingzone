data "aws_ssoadmin_instances" "shopverse_identity_data" {}

resource "aws_identitystore_user" "shopverse_user" {
  identity_store_id = tolist(data.aws_ssoadmin_instances.shopverse_identity_data.identity_store_ids)[0]
  display_name      = "Srivatsasa Janaswamy"
  user_name         = "srivatsasa080390+shopverse@gmail.com"

  name {
    family_name = "Janaswamy"
    given_name  = "Srivatsasa"
  }
}

resource "aws_identitystore_group" "shopverse_group" {
  identity_store_id = tolist(data.aws_ssoadmin_instances.shopverse_identity_data.identity_store_ids)[0]
  display_name      = "shopversegroup"
  description       = "shopverseGroup for managing access to AWS resources"
}

resource "aws_identitystore_group_membership" "shopverse_group_membership" {
  identity_store_id = tolist(data.aws_ssoadmin_instances.shopverse_identity_data.identity_store_ids)[0]
  group_id          = aws_identitystore_group.shopverse_group.group_id
  member_id         = aws_identitystore_user.shopverse_user.user_id
}
