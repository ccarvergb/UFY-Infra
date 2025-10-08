output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.this.id
}

output "private_subnet_ids" {
  value = [for s in aws_subnet.private : s.id]
}

output "public_subnet_ids" {
  value = [for s in aws_subnet.public : s.id]
}


output "private_route_table_ids" {
  value = aws_route_table.private[*].id
}


output "public_route_table_ids" {
  value = aws_route_table.private[*].id
}


output "vpc_name" {
  description = "The name of the VPC"
  value       = var.vpc_name
}