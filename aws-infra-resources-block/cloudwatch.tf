// iam-role for cloudwatch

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

// dashboard

resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = "${local.name_prefix}-dashboard"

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
            ["AWS/EC2", "CPUUtilization", "AutoScalingGroupName", aws_autoscaling_group.app.name],
            ["ContainerInsights", "node_cpu_utilization", "ClusterName", aws_eks_cluster.this.name]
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

// log-groups

locals {
  log_groups = {
    ec2_logs         = "/ec2/app-logs"
    eks_app_logs     = "/eks/app-logs"
    eks_cluster_logs = "/eks/cluster-logs"
  }
}

resource "aws_cloudwatch_log_group" "this" {
  for_each = local.log_groups

  name              = each.value
  retention_in_days = 7
}


resource "aws_sns_topic" "alerts" {
  name = "${local.name_prefix}-alerts"
}

resource "aws_sns_topic_subscription" "email_alert" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.email
}


resource "aws_cloudwatch_metric_alarm" "ec2_high_cpu" {
  alarm_name          = "${local.name_prefix}-ec2-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.app.name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}


resource "aws_cloudwatch_metric_alarm" "eks_node_high_cpu" {
  alarm_name          = "${local.name_prefix}-eks-node-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "node_cpu_utilization"
  namespace           = "ContainerInsights"
  period              = 300
  statistic           = "Average"
  threshold           = 80

  dimensions = {
    ClusterName = aws_eks_cluster.this.name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}


