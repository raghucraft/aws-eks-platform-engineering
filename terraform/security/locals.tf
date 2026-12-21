locals {
    vpc_id = data.terraform_remote_state.networking.outputs.vpc_id

    common_tags = {
        project   = var.project_name
        Environment = var.environment
        ManagedBy = "Terraform"
    }
}