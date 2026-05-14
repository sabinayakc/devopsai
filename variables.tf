variable "ENVIRONMENT" {
  description = "The deployment environment name"
  type        = string
  default     = "development"
}

variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
  default     = "love-my-bucket-so-much-s3"
}

variable "aws_region" {
  description = "AWS region for resource deployment"
  type        = string
  default     = "us-east-2"
}

variable "versioning_enabled" {
  description = "Enable versioning on the S3 bucket"
  type        = bool
  default     = true
}

variable "lifecycle_transition_days" {
  description = "Number of days before transitioning objects to Standard-IA storage class"
  type        = number
  default     = 90
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    Project     = "blob-storage"
    Environment = "development"
    Purpose     = "file-uploads"
    ManagedBy   = "opentofu"
  }
}
