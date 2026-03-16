variable "environment" {
  description = "The deployment environment name"
  type        = string
}

variable "aws_region" {
  description = "AWS region for resource deployment"
  type        = string
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket for blob storage"
  type        = string
}

variable "lifecycle_transition_days" {
  description = "Number of days before transitioning objects to STANDARD_IA storage class"
  type        = number
}

variable "noncurrent_version_expiration_days" {
  description = "Number of days before expiring noncurrent object versions"
  type        = number
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
}
