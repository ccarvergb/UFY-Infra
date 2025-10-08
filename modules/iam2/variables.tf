variable "account_id" {
  description = "Databricks Account ID for MWS workspace"
  type        = string
}

variable "create_user" {
  type    = bool
  default = false
}

variable "create_role" {
  type    = bool
  default = true
}

variable "assume_role_policy_file" {
  type    = string
  default = null
}

variable "policy_files" {
  type    = list(string)
  default = []
}

variable "existing_role_policy_arns" {
  type    = list(string)
  default = []
}

variable "user_name" {
  type = string
}

variable "bucket_name" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}