resource "aws_s3_bucket" "artifacts" {
  bucket        = "campus-booking-artifacts-${var.env}-${var.suffix}"
  force_destroy = true
}

data "aws_elastic_beanstalk_solution_stack" "node" {
  most_recent = true
  name_regex  = "^64bit Amazon Linux 2023 (.*) running Node.js 22(.*)$"
}

resource "aws_elastic_beanstalk_application" "app" {
  name = "campus-booking-${var.env}"
}

resource "aws_elastic_beanstalk_environment" "env" {
  name                = "campus-booking-${var.env}"
  application         = aws_elastic_beanstalk_application.app.name
  solution_stack_name = data.aws_elastic_beanstalk_solution_stack.node.name

  setting {
    namespace = "aws:elasticbeanstalk:environment"
    name      = "EnvironmentType"
    value     = "SingleInstance"
  }
  setting {
    namespace = "aws:elasticbeanstalk:environment"
    name      = "ServiceRole"
    value     = aws_iam_role.eb_service.name
  }
  setting {
    namespace = "aws:autoscaling:launchconfiguration"
    name      = "IamInstanceProfile"
    value     = aws_iam_instance_profile.ec2.name
  }
  setting {
    namespace = "aws:autoscaling:launchconfiguration"
    name      = "InstanceType"
    value     = "t3.micro"
  }
  setting {
    namespace = "aws:elasticbeanstalk:healthreporting:system"
    name      = "SystemType"
    value     = "enhanced"
  }
  setting {
    namespace = "aws:elasticbeanstalk:cloudwatch:logs"
    name      = "StreamLogs"
    value     = "true"
  }
  setting {
    namespace = "aws:elasticbeanstalk:application:environment"
    name      = "TABLE_NAME"
    value     = aws_dynamodb_table.bookings.name
  }
  setting {
    namespace = "aws:elasticbeanstalk:application:environment"
    name      = "SECRET_ID"
    value     = aws_secretsmanager_secret.admin.name
  }
  setting {
    namespace = "aws:elasticbeanstalk:application:environment"
    name      = "AWS_REGION"
    value     = var.region
  }
}
