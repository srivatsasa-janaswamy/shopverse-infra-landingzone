data "aws_ssoadmin_instances" "shopverse_identity_data" {}

data "aws_identitystore_group" "shopverse_group" {
  identity_store_id = tolist(data.aws_ssoadmin_instances.shopverse_identity_data.identity_store_ids)[0]

  alternate_identifier {
    unique_attribute {
      attribute_path  = "DisplayName"
      attribute_value = "shopversegroup"
    }
  }
}

output "group_id" {
  value = data.aws_identitystore_group.shopverse_group.group_id
}




resource "aws_identitystore_group" "shopverse_group" {
  display_name      = "shopversegroup"
  description       = "shopverseGroup for managing access to AWS resources"
  identity_store_id = tolist(data.aws_ssoadmin_instances.shopverse_identity_data.identity_store_ids)[0]
}
