variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the bucket"
  type        = map(string)
  default     = {}
}

variable "versioning_enabled" {
  description = "Enable S3 versioning"
  type        = bool
  default     = false
}

variable "enable_encryption" {
  description = "Enable default encryption (AES256 or aws:kms)"
  type        = bool
  default     = true
}

variable "encryption_algorithm" {
  description = "Encryption algorithm to use (AES256 or aws:kms)"
  type        = string
  default     = "AES256"
}

variable "force_destroy" {
  description = "Allow bucket deletion even if it contains objects"
  type        = bool
  default     = false
}

# Public access block flags (fully user-configurable)
variable "block_public_acls" {
  type        = bool
  default     = true
}

variable "block_public_policy" {
  type        = bool
  default     = true
}

variable "ignore_public_acls" {
  type        = bool
  default     = true
}

variable "restrict_public_buckets" {
  type        = bool
  default     = true
}


variable "vpc_endpoint_id" {
  description = "Optional VPC Endpoint ID to allow access from"
  type        = string
  default     = null
}

