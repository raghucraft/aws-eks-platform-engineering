variable "aws_region" {
    description = "AWS region for development environment"
    type        = string
    default     = "us-east-1"
}

variable "project_name" {
    description  = "Project name used for resource tagging"
    type         = string
    default      = "aws-eks-platform-engineering"
}

variable "environment" {
    description  = "Production environment"
    type         = string
    default      = "Prod"
}

variable "expected_account_id" {
    description = "AWS account ID where development resources are permitted"
    type        = string

    validation {
        condition   = can(regex("^[0-9]{12}$", var.expected_account_id))
        error_message = "AWS account ID must contain exactly 12 digits."
    }
}