variable "account_id" {
  type        = string
  description = "Databricks account ID"
}

variable "vpc_name" {
  type        = string
  description = "Name of the VPC (used for network_name)"
}

variable "vpc_id" {
  type        = string
  description = "Existing VPC ID from VPC module"
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of subnet IDs (usually private subnets) from VPC module"
}

variable "security_group_id" {
  type        = string
  description = "Security Group ID to attach for Databricks workspace"
}

variable "credential_name" {
  type        = string
  description = "Name of the Databricks credentials object"
}

variable "aws_iam_role" {
  type        = string
  description = "Cross-account IAM role ARN for Databricks"
}

variable "bucket_name" {
  type        = string
  description = "S3 bucket for Databricks root storage"
}

variable "workspaces" {
  type = list(object({
    name         = string
    region       = string
    pricing_tier = string
  }))
  description = "List of workspaces to create"
}

resource "time_sleep" "wait" {
  create_duration = "10s"
}