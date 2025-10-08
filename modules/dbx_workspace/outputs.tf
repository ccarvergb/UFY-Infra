output "workspace_ids" {
  description = "List of workspace IDs created"
  value       = [for ws in databricks_mws_workspaces.this : ws.workspace_id]
}

output "workspace_names" {
  description = "List of workspace names created"
  value       = [for ws in databricks_mws_workspaces.this : ws.workspace_name]
}

output "first_workspace_id" {
  description = "ID of the first workspace created"
  value       = databricks_mws_workspaces.this[0].workspace_id
}