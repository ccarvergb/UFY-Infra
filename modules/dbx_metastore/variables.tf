variable "metastore_name" {
  description = "Name of the Unity Catalog metastore"
  type        = string
}

variable "metastore_storage_root" {
  description = "S3 bucket path for Unity Catalog storage (e.g. s3://bucket-name/path)"
  type        = string
}

variable "region" {
  description = "Region for the Unity Catalog metastore"
  type        = string
}

variable "default_catalog_name" {
  description = "Default catalog name"
  type        = string
  default     = "main"
}

variable "create_default_catalog" {
  description = "Whether to create the default catalog"
  type        = bool
  default     = true
}

variable "force_destroy" {
  description = "Allow force destroy of UC metastore"
  type        = bool
  default     = false
}


variable "workspace_id" {
  type        = string
  description = "Workspace ID to assign the metastore to (only required if create_assignment = true)"
  default     = null

  validation {
    condition     = var.create_assignment == false || var.workspace_id != null
    error_message = "You must provide workspace_id when create_assignment = true."
  }
}

variable "create_assignment" {
  type        = bool
  description = "Whether to assign the metastore to a workspace"
  default     = true
}