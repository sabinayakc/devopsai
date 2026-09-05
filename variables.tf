variable "aws_region" {
  description = "AWS region to deploy the invoice storage layer into."
  type        = string
  default     = "us-east-2"
}

variable "environment" {
  description = "Deployment environment name (development, staging, production)."
  type        = string
}

variable "project_slug" {
  description = "Project slug used as a naming prefix for resources."
  type        = string
}

variable "retention_days" {
  description = "Number of days after which invoice objects expire (1-year retention = 365)."
  type        = number
  default     = 365
}
