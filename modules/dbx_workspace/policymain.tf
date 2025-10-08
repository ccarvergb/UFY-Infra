# Alias
provider "databricks" {
  alias = "account"
}
provider "databricks" {
  alias = "workspace"
}

#resource "databricks_cluster_policy" "this" {
#  provider    = databricks.workspace
#  for_each    = var.cluster_policies
#  name        = each.key
#  description = each.value.description
#
#  definition = templatefile("${path.module}/policy/cluster_policy1.tpl", {
#    node_type       = each.value.node_type
#    min_workers     = each.value.min_workers
#    max_workers     = each.value.max_workers
#    default_workers = each.value.default_workers
#  })
#}