
variable "aws_region" {
  description = "AWS region for bootstrap resources"
  type        = string
  default     = "ap-southeast-2"
}

variable "project_name" {
  description = "Project name used for resource tagging"
  type        = string
  default     = "aws-eks-platform-engineering"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "bootstrap"
}

variable "bucket_name_prefix" {
  description = "Prefix for the globally unique Terraform state bucket"
  type        = string
  default     = "aws-eks-platform-tfstate"

  validation {
    condition = (
      length(var.bucket_name_prefix) >= 3 &&
      length(var.bucket_name_prefix) <= 40 &&
      can(regex("^[a-z0-9][a-z0-9-]*[a-z0-9]$", var.bucket_name_prefix))
    )

    error_message = "The bucket prefix must be 3-40 characters, use lowercase letters, numbers and hyphens, and start and end with a letter or number."
  }
}

variable "expected_account_id" {
  description = "AWS account ID where bootstrap resources are permitted"
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.expected_account_id))
    error_message = "AWS account ID must contain exactly 12 digits."
  }
}
