data "terraform_remote_state" "networking" {
    backend = "s3"

    config = {
        bucket = "aws-eks-platform-tfstate-917156309466"
        key    = "aws-eks-platform/networking/terraform.tfstate"
        region = "us-east-1"

    }
}

data "aws_iam_policy_document" "eks_assume_role_policy" {
    statement {
        effect = "Allow"
        actions = ["sts:AssumeRole"]

        principals {
            type    = "Service"
            identifiers = ["eks.amazonaws.com"]
        }
    }
}

data "aws_iam_policy_document" "eks_node_assume_role" {
    statement {
        effect = "Allow"
        actions = ["sts:AssumeRole"]

        principals {
            type   = "Service"
            identifiers = ["ec2.amazonaws.com"]
        }
    }
}     