output "security_group_id" {
  description = "ID of the Bastion security group"
  value       = aws_security_group.bastion.id
}

output "bastion_id" {
  value = aws_security_group.bastion.id
}