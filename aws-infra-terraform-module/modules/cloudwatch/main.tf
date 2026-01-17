resource "aws_sns_topic" "alerts" {
  name = "${var.name_prefix}-alerts"
  tags = var.tags
}

resource "aws_sns_topic_subscription" "email_alert" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.email
}
resource "aws_cloudwatch_metric_alarm" "ec2_high_cpu" {
  alarm_name          = "${var.name_prefix}-ec2-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
  tags          = var.tags
}

resource "aws_cloudwatch_metric_alarm" "eks_node_high_cpu" {
  alarm_name          = "${var.name_prefix}-eks-node-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "node_cpu_utilization"
  namespace           = "ContainerInsights"
  period              = 300
  statistic           = "Average"
  threshold           = 80

  dimensions = {
    ClusterName = var.eks_cluster_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
  tags          = var.tags
}
resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = "${var.name_prefix}-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric"
        x = 0
        y = 0
        width = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/EC2", "CPUUtilization", "AutoScalingGroupName", var.asg_name],
            ["ContainerInsights", "node_cpu_utilization", "ClusterName", var.eks_cluster_name]
          ]
          period = 300
          stat   = "Average"
          region = var.aws_region
          title  = "EC2 & EKS CPU Utilization"
        }
      }
    ]
  })
}
resource "aws_cloudwatch_log_group" "ec2_logs" {
  name              = "/ec2/app-logs"
  retention_in_days = 7
  tags              = var.tags
}

resource "aws_cloudwatch_log_group" "eks_app_logs" {
  name              = "/eks/app-logs"
  retention_in_days = 7
  tags              = var.tags
}

resource "aws_cloudwatch_log_group" "eks_cluster_logs" {
  name              = "/eks/cluster-logs"
  retention_in_days = 7
  tags              = var.tags
}
resource "aws_iam_policy" "cloudwatch_policy" {
  name = "${var.name_prefix}-cloudwatch-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "cloudwatch:PutMetricData",
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "logs:DescribeLogStreams"
      ]
      Resource = "*"
    }]
  })

  tags = var.tags
}
resource "aws_iam_role_policy_attachment" "ec2_cloudwatch_attach" {
  role       = var.ec2_role_name
  policy_arn = aws_iam_policy.cloudwatch_policy.arn
}

resource "aws_iam_role_policy_attachment" "eks_node_cloudwatch_attach" {
  role       = var.eks_node_role_name
  policy_arn = aws_iam_policy.cloudwatch_policy.arn
}
