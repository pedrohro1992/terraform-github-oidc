output "role_arn" {
  description = "ARN of the IAM role to be used as AWS_ROLE_ARN secret"
  value       = aws_iam_role.github_actions.arn
}

output "oidc_provider_arn" {
  value = aws_iam_openid_connect_provider.github.arn
}
