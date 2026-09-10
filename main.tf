terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  common_tags = {
    Project     = "Demo"
    Environment = var.environment
    ManagedBy   = "Sysmic"
    Purpose     = "pdf-invoice-storage"
  }
}

# ---------------------------------------------------------------------------
# S3 bucket for storing PDF invoices (public-read, demo use only)
# ---------------------------------------------------------------------------
resource "aws_s3_bucket" "pdf" {
  bucket = var.bucket_name
  tags   = local.common_tags
}

# Enforce bucket-owner ownership (AWS best practice; disables ACLs)
resource "aws_s3_bucket_ownership_controls" "pdf" {
  bucket = aws_s3_bucket.pdf.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# Enable versioning so overwritten/deleted objects retain prior versions
resource "aws_s3_bucket_versioning" "pdf" {
  bucket = aws_s3_bucket.pdf.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Server-side encryption at rest (SSE-S3) — no cost, no downside
resource "aws_s3_bucket_server_side_encryption_configuration" "pdf" {
  bucket = aws_s3_bucket.pdf.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Relax Block Public Access to permit a public-read bucket policy.
# NOTE: Public exposure is intentional for this DEMO only.
resource "aws_s3_bucket_public_access_block" "pdf" {
  bucket = aws_s3_bucket.pdf.id

  block_public_acls       = true
  block_public_policy     = false
  ignore_public_acls      = true
  restrict_public_buckets = false
}

# Public-read bucket policy: anyone can GET (download) objects
resource "aws_s3_bucket_policy" "pdf_public_read" {
  bucket = aws_s3_bucket.pdf.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.pdf.arn}/*"
      }
    ]
  })

  # Policy must be applied only after the public access block allows it
  depends_on = [aws_s3_bucket_public_access_block.pdf]
}

# Lifecycle: move objects (and old versions) to cheaper storage after N days
resource "aws_s3_bucket_lifecycle_configuration" "pdf" {
  bucket = aws_s3_bucket.pdf.id

  # Versioning must be configured before lifecycle rules referencing versions
  depends_on = [aws_s3_bucket_versioning.pdf]

  rule {
    id     = "transition-to-ia"
    status = "Enabled"

    filter {}

    transition {
      days          = var.ia_transition_days
      storage_class = "STANDARD_IA"
    }

    noncurrent_version_transition {
      noncurrent_days = var.ia_transition_days
      storage_class   = "STANDARD_IA"
    }
  }
}
