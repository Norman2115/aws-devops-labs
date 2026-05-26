resource "aws_iam_user" "dev_user" {
  name = "dev-user"

  force_destroy = true
}

resource "aws_iam_user" "admin_user" {
  name = "admin-user"

  force_destroy = true
}