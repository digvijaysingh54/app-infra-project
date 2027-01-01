# Atlantis runs in its own small VPC so it never depends on infrastructure it manages.
# This stack is deployed by the "Atlantis Server" GitHub Actions workflow, not by Atlantis itself.

module "vpc" {
  source = "git::https://github.com/digvijaysingh54/eks-module.git//module/vpc?ref=v0.0.5"

  cidr_vpc      = var.cidr_vpc
  vpc_name      = "atlantis-vpc"
  subnet_count  = 2
  cidr_subnet   = var.cidr_subnet
  igw_name      = "atlantis-igw"
  route_tb_name = "atlantis-public-rt"
}

module "atlantis" {
  source = "git::https://github.com/digvijaysingh54/eks-module.git//module/atlantis-ec2?ref=v0.0.5"

  vpc_id    = module.vpc.vpc_id_output
  subnet_id = module.vpc.public_subnet_ids[0]

  github_user    = var.github_user
  repo_allowlist = var.repo_allowlist

  github_token_ssm_parameter   = var.github_token_ssm_parameter
  webhook_secret_ssm_parameter = var.webhook_secret_ssm_parameter
  web_password_ssm_parameter   = var.web_password_ssm_parameter

  apply_requirements    = var.apply_requirements
  ui_cidr_blocks        = var.ui_cidr_blocks
  terraform_policy_arns = var.terraform_policy_arns

  tags = var.tags
}