resource "aws_kms_key" "vault_cmk" {
  description             = "Per-tenant FERPA/HIPAA/SB29 CMK (crypto-shred capable)"
  deletion_window_in_days = 30
  enable_key_rotation     = true
}
resource "aws_s3_bucket" "access_logs" {
  bucket = "${var.bucket_name}-audit-logs"
}
resource "aws_s3_bucket" "ferpa_vault" {
  bucket              = var.bucket_name
  object_lock_enabled = true
}
resource "aws_s3_bucket_server_side_encryption_configuration" "vault_sse" {
  bucket = aws_s3_bucket.ferpa_vault.id
  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.vault_cmk.arn
      sse_algorithm     = "aws:kms"
    }
    bucket_key_enabled = true
  }
}
resource "aws_s3_bucket_object_lock_configuration" "vault_worm" {
  bucket = aws_s3_bucket.ferpa_vault.id
  rule {
    default_retention {
      mode = "COMPLIANCE"
      days = var.retention_days
    }
  }
}
resource "aws_s3_bucket_public_access_block" "vault_pab" {
  bucket                  = aws_s3_bucket.ferpa_vault.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
resource "aws_s3_bucket_policy" "tls_anti_clickops" {
  bucket = aws_s3_bucket.ferpa_vault.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "EnforceTLS"
      Effect    = "Deny"
      Principal = "*"
      Action    = "s3:*"
      Resource  = [aws_s3_bucket.ferpa_vault.arn, "${aws_s3_bucket.ferpa_vault.arn}/*"]
      Condition = { Bool = { "aws:SecureTransport" = "false" } }
    }]
  })
}
