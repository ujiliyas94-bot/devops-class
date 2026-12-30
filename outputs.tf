data "aws_caller_identity" "current" {}

output "signin_url" {
  value = format("https://%s.signin.aws.%s/console", data.aws_caller_identity.current.account_id, "amazon.com")
}

output "temporary_password" {
  value     = aws_iam_user_login_profile.console.password
  sensitive = true
}
