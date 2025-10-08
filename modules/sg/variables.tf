variable "vpc_id" {
  description = "VPC ID to attach the security group"
  type        = string
}

variable "allowed_ssh_cidrs" {
  description = "List of CIDRs allowed to SSH to the bastion"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allowed_rdp_cidrs" {
  description = "List of CIDRs allowed to RDP to the bastion"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}