variable "role_name" {
  description = "Name of the IAM role"
  type        = string
}

variable "trust_policy" {
  description = "JSON trust policy document (sts:AssumeRoleWithWebIdentity)"
  type        = string
}

variable "deploy_policy" {
  description = "JSON policy document attached to the role"
  type        = string
  default     = null  # opcional: sem policy padrão
}

