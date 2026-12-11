resource "aws_identitystore_group" "shopverse_group" {
  display_name      = "shopversegroup"
  description       = "shopverseGroup for managing access to AWS resources"
  identity_store_id = tolist(data.aws_ssoadmin_instances.example.identity_store_ids)[0]
}
