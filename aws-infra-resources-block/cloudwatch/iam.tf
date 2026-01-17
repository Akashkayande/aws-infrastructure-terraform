resource "aws_iam_policy" "cloudwatch_policy" {
  name = "${local.name_prefix}-cloudwatch-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "cloudwatch:PutMetricData",
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogStreams"
        ]
        Resource = "*"
      }
    ]
  })
}

# Attach to EC2 role
resource "aws_iam_role_policy_attachment" "ec2_cloudwatch_attach" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = aws_iam_policy.cloudwatch_policy.arn
}

# Attach to EKS node role
resource "aws_iam_role_policy_attachment" "eks_node_cloudwatch_attach" {
  role       = aws_iam_role.eks_node_role.name
  policy_arn = aws_iam_policy.cloudwatch_policy.arn
}

