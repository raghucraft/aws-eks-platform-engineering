
terraform {
  backend "s3" {
    bucket       = "aws-eks-platform-tfstate-613719615912"
    key          = "aws-eks-platform/dev/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
