locals {
  project_name = var.project_name
  environment  = var.environment

  name_prefix = "${local.project_name}-${local.environment}"

  aws_account_id = data.aws_caller_identity.current.account_id
}