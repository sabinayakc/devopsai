output "invoice_bucket_name" {
  description = "Name of the S3 bucket storing PDF invoices."
  value       = aws_s3_bucket.invoices.id
}

output "invoice_bucket_arn" {
  description = "ARN of the invoice S3 bucket."
  value       = aws_s3_bucket.invoices.arn
}

output "invoice_bucket_region" {
  description = "Region the invoice bucket is deployed in."
  value       = aws_s3_bucket.invoices.region
}
