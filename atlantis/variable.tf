variable "aws_region" {
  description = "AWS region for the Atlantis server"
  type        = string
  default     = "us-east-1"
}

variable "cidr_vpc" {
  description = "CIDR block for the Atlantis VPC"
  type        = string
  default     = "10.50.0.0/16"
}

variable "cidr_subnet" {
  description = "First two octets for Atlantis subnets"
  type        = string
  default     = "10.50"
}

variable "github_user" {
  description = "GitHub user that owns the Atlantis personal access token"
  type        = string
  default     = "digvijaysingh54"
}

variable "repo_allowlist" {
  description = "Repositories Atlantis serves"
  type        = list(string)
  default     = ["github.com/digvijaysingh54/app-infra-project"]
}

variable "github_token_ssm_parameter" {
  description = "SSM SecureString holding the GitHub personal access token"
  type        = string
  default     = "/atlantis/github-token"
}

variable "webhook_secret_ssm_parameter" {
  description = "SSM SecureString holding the GitHub webhook secret"
  type        = string
  default     = "/atlantis/webhook-secret"
}

variable "web_password_ssm_parameter" {
  description = "SSM SecureString holding the Atlantis UI password; null disables UI auth"
  type        = string
  default     = "/atlantis/web-password"
}

variable "apply_requirements" {
  description = "PR conditions required before `atlantis apply`"
  type        = list(string)
  default     = ["approved", "mergeable"]
}

variable "ui_cidr_blocks" {
  description = "Your IP ranges allowed to open the Atlantis UI, e.g. [\"203.0.113.10/32\"]"
  type        = list(string)
  default     = []
}

variable "terraform_policy_arns" {
  description = "Policies Atlantis needs to manage the dev stack (VPC, EKS, IAM roles, state bucket)"
  type        = list(string)
  default = [
    "arn:aws:iam::aws:policy/PowerUserAccess",
    "arn:aws:iam::aws:policy/IAMFullAccess",
  ]
}

variable "tags" {
  description = "Tags applied to Atlantis resources"
  type        = map(string)
  default = {
    Environment = "shared"
    ManagedBy   = "Terraform"
    Service     = "atlantis"
  }
}