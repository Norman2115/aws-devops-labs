resource "aws_s3_bucket" "dev_bucket" {
  bucket = "${var.project_name}-dev-bucket"

  force_destroy = true

  tags = {
    Environment = "dev"
  }
}

resource "aws_s3_bucket" "prod_bucket" {
  bucket = "${var.project_name}-prod-bucket"

  force_destroy = true

  tags = {
    Environment = "prod"
  }
}