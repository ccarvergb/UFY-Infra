resource "databricks_mws_workspaces" "this" {
  provider                  = databricks.account
  count                     = length(var.workspaces)
  account_id                = var.account_id
  workspace_name            = var.workspaces[count.index].name
  aws_region                = var.workspaces[count.index].region
  pricing_tier              = var.workspaces[count.index].pricing_tier
  credentials_id            = databricks_mws_credentials.this.credentials_id
  storage_configuration_id  = databricks_mws_storage_configurations.this.storage_configuration_id
  network_id                = databricks_mws_networks.this.network_id
}


resource "databricks_mws_networks" "this" {
  provider                  = databricks.account
  account_id                = var.account_id
  network_name              = var.vpc_name
  vpc_id                    = var.vpc_id
  subnet_ids                = var.subnet_ids
  security_group_ids        = [var.security_group_id]
}

resource "databricks_mws_credentials" "this" {
  provider         = databricks.account
  account_id       = var.account_id
  credentials_name = var.credential_name
  role_arn         = var.aws_iam_role

  depends_on       = [time_sleep.wait]
}

resource "databricks_mws_storage_configurations" "this" {
  provider                    = databricks.account
  account_id                  = var.account_id
  storage_configuration_name  = "storeconf1401-storage-config"
  bucket_name                 = var.bucket_name
}
