module "github_actions_terraform_vpc_role" {
  source = "terraform-aws-modules/iam/aws//modules/iam-role"

  name = "github-actions-terraform-vpc"

  enable_github_oidc     = true
  oidc_wildcard_subjects = ["repo:pedrohro1992/cloud-labs-vpc:*"]

  create_inline_policy = true
  inline_policy_permissions = {
    AllowEC2 = {
      actions   = ["ec2:*"]
      resources = ["*"]
    }
    AllowS3State = {
      actions   = ["s3:GetObject", "s3:PutObject", "s3:DeleteObject"]
      resources = ["arn:aws:s3:::pedrin-clabs-tfmodule-kk1/*"]
    }
    AllowDynamoLock = {
      actions = [
        "dynamodb:GetItem",
        "dynamodb:PutItem",
        "dynamodb:DeleteItem",
      ]
      resources = ["arn:aws:dynamodb:us-east-1:178076226718:table/pedrin-clterraform-locks"]
    }
  }
}

