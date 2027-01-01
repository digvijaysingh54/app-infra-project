# Adopt the bucket created by the bootstrap workflow into this stack's remote state.
# These are no-ops once the resources are in state and can be removed after the first apply.

import {
  to = module.s3_backend.aws_s3_bucket.terraform_state
  id = var.bucket_name
}

import {
  to = module.s3_backend.aws_s3_bucket_versioning.terraform_state
  id = var.bucket_name
}

import {
  to = module.s3_backend.aws_s3_bucket_server_side_encryption_configuration.terraform_state
  id = var.bucket_name
}

import {
  to = module.s3_backend.aws_s3_bucket_public_access_block.terraform_state
  id = var.bucket_name
}