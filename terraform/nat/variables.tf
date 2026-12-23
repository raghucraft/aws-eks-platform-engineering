variable "aws_region" {
  description = "AWS region for NAT resources"
  type        = string
}

variable "project_name" {
  description = "Project name used for resource tagging"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "prod"

  validation {
    condition     = var.environment == "prod"
    error_message = "Only the prod environment is permitted in this configuration."
  }
}

variable "nat_gateway_count" {
  description = "Number of NAT Gateways to provision (0 = none, 1 = shared dev, 2 = Multi-AZ)"
  type        = number
  default     = 1

  validation {
    condition     = contains([0, 1, 2], var.nat_gateway_count)
    error_message = "nat_gateway_count must be 0, 1, or 2."
  }
}
