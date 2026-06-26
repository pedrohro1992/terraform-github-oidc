resource "aws_iam_role" "this" {
  name               = var.role_name
  assume_role_policy = var.trust_policy
}

resource "aws_iam_role_policy" "this" {
  count  = var.deploy_policy != null ? 1 : 0
  role   = aws_iam_role.this.name
  policy = var.deploy_policy
}
