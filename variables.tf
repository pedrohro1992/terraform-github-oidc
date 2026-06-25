variable "github_owner" {
  description = "GitHub owner (user or organization)"
  type        = string
  default = "pedrohro1992"
}

variable "github_repo" {
  description = "GitHub repository name"
  type        = string
  default = "cloud-labs-vpc"
}

variable "role_name" {
  description = "Name of the IAM role for GitHub Actions"
  type        = string
  default     = "github-actions-terraform"
}

variable "state_bucket_arn" {
  description = "ARN of the S3 bucket for Terraform state"
  type        = string
  default = "arn:aws:s3:::pedrin-clabs-tfmodule-kk1"
}

variable "lock_table_arn" {
  description = "ARN of the DynamoDB table for Terraform state locking"
  type        = string
  default = "arn:aws:dynamodb:us-east-1:178076226718:table/pedrin-clterraform-locks"
}
