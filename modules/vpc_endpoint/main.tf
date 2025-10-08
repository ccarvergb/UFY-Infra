resource "aws_vpc_endpoint" "this" {
  count             = var.enable ? 1 : 0
  vpc_id            = var.vpc_id
  service_name      = var.service_name
  vpc_endpoint_type = var.endpoint_type

  # Only for Gateway endpoints
  route_table_ids   = var.endpoint_type == "Gateway" ? var.route_table_ids : null

  # Only for Interface endpoints
  subnet_ids         = var.endpoint_type == "Interface" ? var.subnet_ids : null
  private_dns_enabled = var.endpoint_type == "Interface" ? var.private_dns_enabled : null

  tags = merge(
    var.tags,
    { Name = "${var.name}-${var.endpoint_type}-endpoint" }
  )
}