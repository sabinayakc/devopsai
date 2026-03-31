# -----------------------------------------------------------------------------
# IAM Role — S3 Access Role (EC2 assume role)
# -----------------------------------------------------------------------------
data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "s3_access_role" {
  name               = "s3-access-role-${var.ENVIRONMENT}"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
  tags               = var.tags
}

# -----------------------------------------------------------------------------
# IAM Policy — S3 CRUD Operations
# -----------------------------------------------------------------------------
data "aws_iam_policy_document" "s3_access" {
  statement {
    sid    = "S3BucketLevelAccess"
    effect = "Allow"

    actions = [
      "s3:ListBucket",
    ]

    resources = [
      aws_s3_bucket.this.arn,
    ]
  }

  statement {
    sid    = "S3ObjectLevelAccess"
    effect = "Allow"

    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
    ]

    resources = [
      "${aws_s3_bucket.this.arn}/*",
    ]
  }
}

resource "aws_iam_policy" "s3_access" {
  name        = "s3-access-policy-${var.ENVIRONMENT}"
  description = "Policy granting CRUD access to the ${local.bucket_name} S3 bucket"
  policy      = data.aws_iam_policy_document.s3_access.json
  tags        = var.tags
}

# -----------------------------------------------------------------------------
# Attach Policy to Role
# -----------------------------------------------------------------------------
resource "aws_iam_role_policy_attachment" "s3_access" {
  role       = aws_iam_role.s3_access_role.name
  policy_arn = aws_iam_policy.s3_access.arn
}
