# S3 Static Website Hosting with CloudFront

This project demonstrates how to build a secure and highly available static website hosting solution on AWS using Terraform. It provisions a complete architecture including:
- An Amazon S3 bucket to host static website content
- A separate Amazon S3 bucket dedicated to custom error pages and fallback responses
- A CloudFront distribution to deliver content globally with low latency
- Origin Access Control (OAC) to securely restrict direct access to S3 buckets
- Bucket policies that allow access only through CloudFront