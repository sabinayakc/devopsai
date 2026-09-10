variable "aws_region" {
  type        = string
  description = "AWS region where the S3 bucket is created."
  default     = "us-east-2"
}

variable "bucket_name" {
  type        = string
  description = "Globally unique name for the S3 bucket that stores PDF invoices."
  default     = "demo-day-metronet"
}

variable "environment" {
  type        = string
  description = "Environment name used for tagging."
  default     = "development"
}

variable "ia_transition_days" {
  type        = number
  description = "Days after which objects transition to STANDARD_IA (cheaper) storage."
  default     = 90
}
