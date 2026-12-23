output "vpc_id" {
  description = "Production VPC ID"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "Production VPC CIDR block"
  value       = aws_vpc.main.cidr_block
}

output "availability_zones" {
  description = "Availability Zones used by the VPC"
  value       = local.availability_zones
}

output "public_subnet_ids" {
  description = "Public subnet IDs for internet-facing ALBs"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "Private subnet IDs for EKS worker nodes"
  value       = aws_subnet.private[*].id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.main.id
}

output "private_route_table_id" {
  description = "Private route table ID used by NAT Gateway routes"
  value       = aws_route_table.private.id
}
