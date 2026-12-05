provider "aws" {
  region = var.region
  default_tags {
    tags = { ManagedBy = "Terraform-AntiClickOps", Framework = "FERPA-SB29-HIPAA", Residency = "us-east-2" }
  }
}
