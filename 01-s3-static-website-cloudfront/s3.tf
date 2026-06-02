resource "aws_s3_bucket" "website_bucket" {
  bucket = "${var.project_name}-website-bucket"

  force_destroy = true

  tags = {
    Name = "${var.project_name}-website-bucket"
  }
}

resource "aws_s3_bucket" "error_bucket" {
  bucket = "${var.project_name}-error-bucket"

  force_destroy = true

  tags = {
    Name = "${var.project_name}-error-bucket"
  }
}

resource "aws_s3_object" "index_html" {
  bucket       = aws_s3_bucket.website_bucket.id
  key          = "index.html"
  source       = "${path.module}/website/index.html"
  content_type = "text/html"
}

resource "aws_s3_object" "error_html" {
  bucket       = aws_s3_bucket.error_bucket.id
  key          = "error.html"
  source       = "${path.module}/website/error.html"
  content_type = "text/html"
}

data "aws_iam_policy_document" "website_bucket_policy" {
  statement {
    sid = "AllowCloudFrontServicePrincipalReadOnlyAccess"
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions = ["s3:GetObject", "s3:ListBucket"]

    resources = ["${aws_s3_bucket.website_bucket.arn}/*", aws_s3_bucket.website_bucket.arn]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [aws_cloudfront_distribution.s3_distribution.arn]
    }
  }
}

data "aws_iam_policy_document" "error_bucket_policy" {
  statement {
    sid = "AllowCloudFrontServicePrincipalReadOnlyAccess"
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions = ["s3:GetObject", "s3:ListBucket"]

    resources = ["${aws_s3_bucket.error_bucket.arn}/*", aws_s3_bucket.error_bucket.arn]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [aws_cloudfront_distribution.s3_distribution.arn]
    }
  }
}

resource "aws_s3_bucket_policy" "allow_public_read_website" {
  bucket = aws_s3_bucket.website_bucket.id
  policy = data.aws_iam_policy_document.website_bucket_policy.json
}

resource "aws_s3_bucket_policy" "allow_public_read_error" {
  bucket = aws_s3_bucket.error_bucket.id
  policy = data.aws_iam_policy_document.error_bucket_policy.json
}