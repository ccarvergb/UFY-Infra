# Alias
provider "databricks" {
  alias = "account"
}
provider "databricks" {
  alias = "workspace"
}

# 1. Unity Catalog Metastore
resource "databricks_metastore" "this" {
  provider     = databricks.account
  name          = var.metastore_name
  storage_root  = var.metastore_storage_root
  region        = var.region
  force_destroy = var.force_destroy
}


# 2. Assign Metastore to Workspace (optional)
resource "databricks_metastore_assignment" "this" {
  provider     = databricks.account
  count        = var.create_assignment ? 1 : 0

  workspace_id = var.workspace_id
  metastore_id = databricks_metastore.this.id
}






# 3. Optionally Create Default Catalog
#resource "databricks_catalog" "default" {
#  provider     = databricks.workspace 
#  count        = var.create_default_catalog ? 1 : 0
#  metastore_id = databricks_metastore.this.id
#  name         = var.default_catalog_name
#  comment      = "Default catalog for workspace"
#  properties   = {}
#
#}
#
#resource "databricks_default_namespace_setting" "this" {
#  count = var.default_catalog_name != "" ? 1 : 0
#  provider = databricks.workspace
#  namespace {
#    value = var.default_catalog_name
#  }
#
#  #depends_on = [databricks_catalog.default]
#}