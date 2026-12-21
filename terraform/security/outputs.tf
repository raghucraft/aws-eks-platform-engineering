output "eks_cluster_role_arn" {
  description = "IAM Role ARN for the EKS control plane"
  value       = aws_iam_role.eks_cluster.arn
}

output "eks_node_role_arn" {
    description = "IAM Role ARN for EKS worker nodes"
    value       = aws_iam_role.eks_node.arn
}

output "eks_nodes_security_group_id" {
    description = "Security group ID for EKS worker nodes"
    value       = aws_security_group.eks_nodes.id
}
output "vpc_id" {
    description = "VPC ID used by the security component"
    value       = local.vpc_id
}