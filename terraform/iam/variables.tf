variable "aws_region" {
  description = "AWS region where IAM resources are managed"
  type        = string
}

variable "project_name" {
  description = "Project name used for resource naming and tagging"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  default = "prod"

  validation {
    condition     = var.environment == "prod"
    error_message = "Only the prod environment is supported."
  }
}