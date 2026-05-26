resource "aws_s3_bucket" "source_bucket" {
  bucket = "${var.project_name}-source-bucket"

  force_destroy = true

  tags = {
    Name = "${var.project_name}-source-bucket"
  }
}

resource "aws_s3_bucket" "destination_bucket" {
  bucket = "${var.project_name}-destination-bucket"

  force_destroy = true

  tags = {
    Name = "${var.project_name}-destination-bucket"
  }
}

resource "aws_s3_bucket_notification" "bucket_notification" {
  bucket = aws_s3_bucket.source_bucket.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.lambda.arn
    events              = ["s3:ObjectCreated:*"]
    filter_suffix       = ".jpg"
  }

  lambda_function {
    lambda_function_arn = aws_lambda_function.lambda.arn
    events              = ["s3:ObjectCreated:*"]
    filter_suffix       = ".jpeg"
  }

  lambda_function {
    lambda_function_arn = aws_lambda_function.lambda.arn
    events              = ["s3:ObjectCreated:*"]
    filter_suffix       = ".png"
  }
}