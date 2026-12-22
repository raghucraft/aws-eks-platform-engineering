resource "aws_iam_role" "vpc_cni" {
  name        = "${local.name_prefix}-vpc-cni"
  description = "IAM role for Amazon VPC CNI using EKS Pod Idnetity"

  assume_role_policy = data.aws_iam_policy_document.pod_identity_trust.json
}

resource "aws_iam_role_policy_attachment" "vpc_cni" {
  role       = aws_iam_role.vpc_cni.name
  policy_arn = data.aws_iam_policy.vpc_cni.arn
}

resource "aws_iam_role" "ebs_csi" {
  name        = "${local.name_prefix}-ebs-csi"
  description = "IAM role for Amazon EBS CSI Driver using EKS Pod Identity"

  assume_role_policy = data.aws_iam_policy_document.pod_identity_trust.json
}

resource "aws_iam_role_policy_attachment" "ebs_csi" {
  role       = aws_iam_role.ebs_csi.name
  policy_arn = data.aws_iam_policy.ebs_csi.arn
}