output "nat_gateway_ids" {
  description = "IDs of provisioned NAT Gateways"
  value       = aws_nat_gateway.main[*].id
}

output "nat_public_ips" {
  description = "Elastic IPs attached to NAT Gateways"
  value       = aws_eip.nat[*].public_ip
}
