terraform {
  backend "s3" {
    bucket       = "aws-eks-platform-tfstate-917156309466"
    key          = "aws-eks-platform/networking/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
