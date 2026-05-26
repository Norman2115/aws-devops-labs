# EC2, ELB and VPC Architecture

This project demonstrates how to build a scalable and secure AWS infrastructure using Terraform. It provisions a complete architecture including 
- A custom Virtual Private Cloud (VPC) with public and private subnets
- Security groups for controlled network access
- EC2 instances launched via an Auto Scaling Group for high availability
- An Elastic Load Balancer (ELB) to distribute traffic across instances
- IAM roles for secure instance access
- S3 bucket integration for health check logging