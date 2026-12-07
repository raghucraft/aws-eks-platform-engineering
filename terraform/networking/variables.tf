variable "aws_region" {
  description = "AWS region for production networking"
  type        = string
}

variable "project_name" {
  description = "Project name used for resource tagging"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  default = "prod"

  validation {
    condition     = var.environment == "prod"
    error_message = "Only the prod environment is permitted in this configuration."
  }
}

variable "vpc_cidr" {
  description = "CIDR block allocated to the production VPC"
  type        = string
}
