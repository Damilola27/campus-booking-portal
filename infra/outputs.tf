output "app_url" {
  value = aws_elastic_beanstalk_environment.env.cname
}

output "artifacts_bucket" {
  value = aws_s3_bucket.artifacts.bucket
}

output "eb_app" {
  value = aws_elastic_beanstalk_application.app.name
}

output "eb_env" {
  value = aws_elastic_beanstalk_environment.env.name
}
