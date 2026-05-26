// IAM Groups

resource "aws_iam_group" "dev_group" {
  name = "dev-group"
  path = "/"
}

resource "aws_iam_group" "admin_group" {
  name = "admin-group"
  path = "/"
}

// IAM Group Membership

resource "aws_iam_group_membership" "dev_group_membership" {
  name = "dev-group-membership"
  users = [
    aws_iam_user.dev_user.name
  ]
  group = aws_iam_group.dev_group.name
}

resource "aws_iam_group_membership" "admin_group_membership" {
  name = "admin-group-membership"
  users = [
    aws_iam_user.admin_user.name
  ]
  group = aws_iam_group.admin_group.name
}