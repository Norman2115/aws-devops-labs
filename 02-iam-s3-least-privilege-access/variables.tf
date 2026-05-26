variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "iam-s3-least-privilege"
}

variable "owner" {
  description = "The owner of the resources"
  type        = string
  default     = "norman"
}

variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "ap-southeast-1"
}