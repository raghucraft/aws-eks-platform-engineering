
output "state_bucket_name" {
  description = "Name of the S3 bucket used for Terraform remote state"
  value       = aws_s3_bucket.terraform_state.id
}

output "state_bucket_arn" {
  description = "ARN of the Terraform state bucket"
  value       = aws_s3_bucket.terraform_state.arn
}

output "aws_account_id" {
  description = "AWS account ID where the bucket was created"
  value       = data.aws_caller_identity.current.account_id
}

output "aws_region" {
  description = "AWS region where the state bucket is managed"
  value       = var.aws_region
}
