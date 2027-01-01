module "s3_backend" {
  source = "git::https://github.com/digvijaysingh54/eks-module.git//module/s3-backend?ref=v0.0.4"

  bucket_name = var.bucket_name
  environment = var.environment
}