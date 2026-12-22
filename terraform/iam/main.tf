resource "aws_iam_role" "vpc_cni" {
  name        = "${local.name_prefix}-vpc-cni"
  description = "IAM role for Amazon VPC CNI using EKS Pod Idnetity"

  assume_role_policy = data.aws_iam_policy_document.Pod_identity_trust.json
}

resource "aws_iam_role_policy_attachment" "vpc_cni" {
  role       = aws_iam_role.vpc_cni.name
  policy_arn = data.aws_iam_policy.vpc_cni.arn
}