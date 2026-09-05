locals {
  name_prefix = "${var.project_slug}-${var.environment}"
}

# Random suffix to keep the S3 bucket name globally unique.
resource "random_id" "bucket_suffix" {
  byte_length = 4
}

# ---------------------------------------------------------------------------
# S3 bucket for invoice PDF documents
# Key layout: invoices/{customerId}/{invoiceId}.pdf
# ---------------------------------------------------------------------------
resource "aws_s3_bucket" "invoices" {
  bucket = "${local.name_prefix}-invoices-${random_id.bucket_suffix.hex}"
}

resource "aws_s3_bucket_public_access_block" "invoices" {
  bucket = aws_s3_bucket.invoices.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "invoices" {
  bucket = aws_s3_bucket.invoices.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_versioning" "invoices" {
  bucket = aws_s3_bucket.invoices.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "invoices" {
  bucket = aws_s3_bucket.invoices.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "invoices" {
  bucket = aws_s3_bucket.invoices.id

  # Ensure versioning is configured before applying lifecycle rules.
  depends_on = [aws_s3_bucket_versioning.invoices]

  rule {
    id     = "expire-invoices"
    status = "Enabled"

    filter {
      prefix = "invoices/"
    }

    # 1-year retention: expire current objects after retention_days.
    expiration {
      days = var.retention_days
    }

    # Clean up old versions shortly after they become noncurrent so
    # versioning does not accumulate cost beyond the retention window.
    noncurrent_version_expiration {
      noncurrent_days = 30
    }

    # Abort incomplete multipart uploads to avoid orphaned storage cost.
    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}
