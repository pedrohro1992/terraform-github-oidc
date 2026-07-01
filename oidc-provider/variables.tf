variable "tags" {
  description = "Tags for the resource"
  type = map(string)
  default = {
    "Terraform" = "true"
  }
}



