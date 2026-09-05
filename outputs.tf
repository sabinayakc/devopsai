output "invoices_bucket_name" {
  description = "Name of the S3 bucket storing invoice PDF documents."
  value       = aws_s3_bucket.invoices.bucket
}

output "invoices_bucket_arn" {
  description = "ARN of the S3 bucket storing invoice PDF documents."
  value       = aws_s3_bucket.invoices.arn
}

output "invoices_table_name" {
  description = "Name of the DynamoDB table indexing invoice metadata."
  value       = aws_dynamodb_table.invoices.name
}

output "invoices_table_arn" {
  description = "ARN of the DynamoDB table indexing invoice metadata."
  value       = aws_dynamodb_table.invoices.arn
}

output "invoices_table_customer_index" {
  description = "Name of the GSI used to query invoices by customer ID."
  value       = "customerId-createdAt-index"
}
