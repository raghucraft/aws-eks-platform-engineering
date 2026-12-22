output "vpc_cni_role_arn" {
  description = "IAM role ARN for the Amazon VPC CNI add-on"
  value       = aws_iam_role.vpc_cni.arn
}

output "vpc_cni_role_name" {
  description = "IAM role name for the Amazon VPC CNI add-on"
  value       = aws_iam_role.vpc_cni.name
}