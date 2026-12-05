variable "bucket_name" {
  type = string
}

variable "region" {
  type    = string
  default = "us-east-2"
  validation {
    condition     = var.region == "us-east-2"
    error_message = "Must deploy in us-east-2 (Ohio)."
  }
}

variable "retention_days" {
  type    = number
  default = 2555
  validation {
    condition     = var.retention_days >= 2555
    error_message = "Minimum 2555 days (7 yrs) required."
  }
}
