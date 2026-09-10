variable "aws_region" {
  description = "AWS region where infrastructure is provisioned."
  type        = string
}

variable "invoice_bucket_name" {
  description = "Globally-unique name of the S3 bucket used to store PDF invoices."
  type        = string
}

variable "environment" {
  description = "Deployment environment name (development, staging, production)."
  type        = string
  default     = "development"
}
