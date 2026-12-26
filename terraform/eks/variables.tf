variable "aws_region" {
  description = "AWS region for the EKS cluster"
  type        = string
}

variable "project_name" {
  description = "Project name used for resource naming and tagging"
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

variable "cluster_version" {
  description = "Kubernetes control plane version for EKS"
  type        = string
}

variable "endpoint_private_access" {
  description = "Enable private EKS API server endpoint"
  type        = bool
  default     = true
}

variable "endpoint_public_access" {
  description = "Enable public EKS API server endpoint"
  type        = bool
  default     = true
}

variable "public_access_cidrs" {
  description = "CIDR blocks allowed to reach the public EKS API endpoint"
  type        = list(string)
  default     = []
}

variable "enabled_cluster_log_types" {
  description = "Control plane log types to send to CloudWatch Logs"
  type        = list(string)
  default     = ["api", "audit", "authenticator"]
}

variable "deletion_protection" {
  description = "Enable EKS cluster deletion protection"
  type        = bool
  default     = false
}
