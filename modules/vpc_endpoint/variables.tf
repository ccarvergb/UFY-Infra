variable "vpc_id" {
  type        = string
  description = "The ID of the VPC where the endpoint will be created"
}

variable "endpoint_type" {
  type        = string
  default     = "Gateway"
}

variable "service_name" {
  type        = string
  description = "AWS service name for the VPC endpoint (e.g., com.amazonaws.eu-west-1.s3)"
}

variable "subnet_ids" {
  type        = list(string)
  default     = []
}

variable "route_table_ids" {
  type        = list(string)
  default     = []
}

variable "private_dns_enabled" {
  type        = bool
  default     = true
}

variable "name" {
  type        = string
}

variable "enable" {
  type        = bool
  default     = true
}

variable "tags" {
  type        = map(string)
  default     = {}
}

variable "vpc_name" {
  type        = string
  description = "Name of the VPC, used for tagging resources"
  default     = "my-vpc"  # optional default
}