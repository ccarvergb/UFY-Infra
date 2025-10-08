output "iam_role_arn" {
  description = "ARN of the IAM role created for Databricks"
  value       = try(aws_iam_role.this[0].arn, null)
}