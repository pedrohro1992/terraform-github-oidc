terraform {
  backend "s3" {
    bucket         = "pedrin-clabs-tfmodule-kk1"
    key            = "sec/github-oidc/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "pedrin-clterraform-locks"
    encrypt        = true
  }
}

