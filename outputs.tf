output "bucket_name" {
  description = "Name of the S3 bucket storing PDF invoices."
  value       = aws_s3_bucket.pdf.id
}

output "bucket_arn" {
  description = "ARN of the S3 bucket."
  value       = aws_s3_bucket.pdf.arn
}

output "bucket_regional_domain" {
  description = "Regional domain name of the bucket."
  value       = aws_s3_bucket.pdf.bucket_regional_domain_name
}

output "object_url_format" {
  description = "URL format for downloading an uploaded PDF object."
  value       = "https://${aws_s3_bucket.pdf.id}.s3.${var.aws_region}.amazonaws.com/<object-key>"
}
