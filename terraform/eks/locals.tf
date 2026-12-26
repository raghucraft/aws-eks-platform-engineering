locals {
  cluster_name           = "${var.project_name}-eks"
  vpc_id                 = data.terraform_remote_state.networking.outputs.vpc_id
  private_subnet_ids     = data.terraform_remote_state.networking.outputs.private_subnet_ids
  public_subnet_ids      = data.terraform_remote_state.networking.outputs.public_subnet_ids
  cluster_role_arn       = data.terraform_remote_state.security.outputs.eks_cluster_role_arn
  node_security_group_id = data.terraform_remote_state.security.outputs.eks_nodes_security_group_id

  # Passing both public and private subnets satisfies EKS multi-AZ ENI placement;
  # worker node groups will still be placed in private_subnet_ids.
  cluster_subnet_ids = concat(local.private_subnet_ids, local.public_subnet_ids)

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
