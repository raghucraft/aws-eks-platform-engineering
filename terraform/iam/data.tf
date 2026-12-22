data "terraform_remote_state" "networking" {
  backend = "s3"

  config = {
    bucket = "aws-eks-platform-tfstate-917156309466"
    key    = "aws-eks-platform/networking/terraform.tfstate"
    region = "us-east-1"
  }
}

data "aws_caller_identity" "current" {}

data "aws_iam_policy" "vpc_cni" {
  arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}

data "aws_iam_policy_document" "pod_identity_trust" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole",
      "sts:TagSession"
    ]

    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [local.aws_account_id]
    }

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = ["arn:aws:eks:${var.aws_region}:${local.aws_account_id}:cluster/*"]

    }
  }
}

data "aws_iam_policy" "ebs_csi" {
  arn = "arn:aws:iam::aws:policy/AmazonEBSCSIDriverPolicyV2"
}