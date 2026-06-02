resource "null_resource" "build_lambda" {
  triggers = {
    package_json = filebase64sha256("${path.module}/lambda/package.json")
    code         = filebase64sha256("${path.module}/lambda/index.js")
  }

  provisioner "local-exec" {
    command = "docker run --rm --platform linux/amd64 -v ${path.module}/lambda:/var/task public.ecr.aws/sam/build-nodejs24.x:latest /bin/sh -c 'npm install --omit=dev'"
  }
}

data "archive_file" "lambda" {
  type        = "zip"
  source_dir  = "${path.module}/lambda"
  output_path = "${path.module}/lambda/function.zip"

  depends_on = [null_resource.build_lambda]
}

resource "aws_lambda_function" "lambda" {
  filename      = data.archive_file.lambda.output_path
  function_name = "image-thumbnail-resizer"
  role          = aws_iam_role.lambda_role.arn
  handler       = "index.handler"
  code_sha256   = data.archive_file.lambda.output_base64sha256
  runtime       = "nodejs24.x"

  tags = {
    Name = "${var.project_name}-lambda"
  }

  environment {
    variables = {
      DEST_BUCKET = aws_s3_bucket.destination_bucket.bucket
    }
  }
}

resource "aws_lambda_permission" "allow_s3" {
  statement_id  = "AllowExecutionFromS3Bucket"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.lambda.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.source_bucket.arn
}