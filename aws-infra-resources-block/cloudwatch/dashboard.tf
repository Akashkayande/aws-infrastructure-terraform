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
