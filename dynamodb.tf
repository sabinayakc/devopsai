# ---------------------------------------------------------------------------
# DynamoDB metadata index for invoices
#
# Access patterns:
#   - Lookup by invoice ID   -> partition key `invoiceId`
#   - Lookup by customer ID  -> GSI on `customerId`
#
# Item shape (attributes stored by the future API, not all declared here since
# DynamoDB is schemaless beyond key attributes):
#   invoiceId  (S) - partition key
#   customerId (S) - GSI partition key
#   s3Key      (S) - pointer to the PDF in S3 (invoices/{customerId}/{invoiceId}.pdf)
#   amount     (N)
#   status     (S) - paid | unpaid | overdue
#   createdAt  (S) - ISO-8601 timestamp
# ---------------------------------------------------------------------------
resource "aws_dynamodb_table" "invoices" {
  name         = "${local.name_prefix}-invoices"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "invoiceId"

  attribute {
    name = "invoiceId"
    type = "S"
  }

  attribute {
    name = "customerId"
    type = "S"
  }

  attribute {
    name = "createdAt"
    type = "S"
  }

  # Retrieve all invoices for a customer, most recent first (sorted by createdAt).
  global_secondary_index {
    name            = "customerId-createdAt-index"
    hash_key        = "customerId"
    range_key       = "createdAt"
    projection_type = "ALL"
  }

  point_in_time_recovery {
    enabled = true
  }

  server_side_encryption {
    enabled = true
  }
}
