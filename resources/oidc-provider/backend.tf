terraform {
  backend "s3" {
    bucket         = "pedrin-clabs-tfmodule-kk1"
    key            = "github-oidc/oidc-provider/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "pedrin-clterraform-locks"
    encrypt        = true
  }
}

