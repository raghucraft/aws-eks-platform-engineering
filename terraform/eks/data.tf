data "terraform_remote_state" "networking" {
  backend = "s3"

  config = {
    bucket       = "aws-eks-platform-tfstate-917156309466"
    key          = "aws-eks-platform/networking/terraform.tfstate"
    region       = var.aws_region
    encrypt      = true
    use_lockfile = true
  }
}

data "terraform_remote_state" "security" {
  backend = "s3"

  config = {
    bucket       = "aws-eks-platform-tfstate-917156309466"
    key          = "aws-eks-platform/security/terraform.tfstate"
    region       = var.aws_region
    encrypt      = true
    use_lockfile = true
  }
}

data "terraform_remote_state" "iam" {
  backend = "s3"

  config = {
    bucket       = "aws-eks-platform-tfstate-917156309466"
    key          = "aws-eks-platform/iam/terraform.tfstate"
    region       = var.aws_region
    encrypt      = true
    use_lockfile = true
  }
}
