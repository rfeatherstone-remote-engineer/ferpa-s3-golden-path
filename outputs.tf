output "vault_bucket_arn" { value = aws_s3_bucket.ferpa_vault.arn }
output "kms_cmk_arn" { value = aws_kms_key.vault_cmk.arn }
output "audit_log_bucket_id" { value = aws_s3_bucket.access_logs.id }
