resource "aws_iam_group_policy" "dev_group_policy" {
  name  = "dev-group-policy"
  group = aws_iam_group.dev_group.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket",
          "s3:GetObject",
          "s3:PutObject"
        ]
        Resource = [
          aws_s3_bucket.dev_bucket.arn,
          "${aws_s3_bucket.dev_bucket.arn}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket",
          "s3:GetObject"
        ]
        Resource = [
          aws_s3_bucket.prod_bucket.arn,
          "${aws_s3_bucket.prod_bucket.arn}/*"
        ]
      }
    ]
  })
}

resource "aws_iam_group_policy" "admin_group_policy" {
  name  = "admin-group-policy"
  group = aws_iam_group.admin_group.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:*"
        ]
        Resource = [
          aws_s3_bucket.dev_bucket.arn,
          "${aws_s3_bucket.dev_bucket.arn}/*",
          aws_s3_bucket.prod_bucket.arn,
          "${aws_s3_bucket.prod_bucket.arn}/*"
        ]
      }
    ]
  })
}
