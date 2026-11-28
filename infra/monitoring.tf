resource "aws_applicationinsights_application" "ai" {
  resource_group_name = aws_resourcegroups_group.rg.name
  auto_config_enabled = true
  depends_on          = [aws_elastic_beanstalk_environment.env]
}

resource "aws_sns_topic" "alerts" {
  name = "campus-booking-alerts-${var.env}"
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

resource "aws_cloudwatch_metric_alarm" "unhealthy" {
  alarm_name          = "campus-booking-env-degraded-${var.env}"
  namespace           = "AWS/ElasticBeanstalk"
  metric_name         = "EnvironmentHealth"
  dimensions          = { EnvironmentName = aws_elastic_beanstalk_environment.env.name }
  statistic           = "Maximum"
  period              = 60
  evaluation_periods  = 2
  threshold           = 15
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = [aws_sns_topic.alerts.arn]
}
