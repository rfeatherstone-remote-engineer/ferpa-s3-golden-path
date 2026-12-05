module "ferpa_vault" {
  source         = "../../"
  bucket_name    = "ohio-district-ferpa-vault-demo"
  retention_days = 2555
}
