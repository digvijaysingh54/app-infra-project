variable "bucket_name" {
  type        = string
  description = "Name of the S3 bucket for Terraform state"
}

variable "environment" {
  type        = string
  default     = "shared"
  description = "Environment name"
}