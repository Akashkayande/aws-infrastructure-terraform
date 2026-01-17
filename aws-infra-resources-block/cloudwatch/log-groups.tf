resource "aws_cloudwatch_log_group" "ec2_logs" {
  name              = "/ec2/app-logs"
  retention_in_days = 7
}

resource "aws_cloudwatch_log_group" "eks_app_logs" {
  name              = "/eks/app-logs"
  retention_in_days = 7
}

resource "aws_cloudwatch_log_group" "eks_cluster_logs" {
  name              = "/eks/cluster-logs"
  retention_in_days = 7
}
