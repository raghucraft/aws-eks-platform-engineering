locals {
  public_subnet_ids      = data.terraform_remote_state.networking.outputs.public_subnet_ids
  private_route_table_id = data.terraform_remote_state.networking.outputs.private_route_table_id

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
