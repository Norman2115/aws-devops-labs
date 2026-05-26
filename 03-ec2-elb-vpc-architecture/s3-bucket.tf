resource "aws_s3_bucket" "log_bucket" {
  bucket = "${var.project_name}-log-bucket"

  force_destroy = true

  tags = {
    Name = "${var.project_name}-log-bucket"
  }
}

data "aws_caller_identity" "current" {}

resource "aws_s3_bucket_policy" "log_bucket_policy" {
  bucket = aws_s3_bucket.log_bucket.id
  policy = jsonencode({
    "Version" = "2012-10-17",
    "Statement" = [
      {
        "Effect" = "Allow",
        "Principal" = {
          "Service" = "logdelivery.elasticloadbalancing.amazonaws.com"
        }
        "Action"   = "s3:PutObject",
        "Resource" = "${aws_s3_bucket.log_bucket.arn}/health-logs/AWSLogs/${data.aws_caller_identity.current.account_id}/*"
      }
    ]
  })
}