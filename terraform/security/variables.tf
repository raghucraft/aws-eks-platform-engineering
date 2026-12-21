variable "aws_region" {
    description = "AWS region"
    type        = string
}

variable "project_name" {
    description = "project name"
    type        = string
}

variable "environment" {
    description = "Deployment environment"
    type        = string
    default     = "prod"
    
    validation {
        condition   = var.environment == "prod"
        error_message = "Environment must be prod"
    }
}

