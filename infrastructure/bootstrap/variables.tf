variable "aws_region" {
  type    = string
  default = "eu-west-3"
}

variable "github_repo" {
  type        = string
  default     = "gasilovskidavid/biopod"
  description = "owner/repo that the GitHub Actions OIDC role trusts."
}

variable "create_oidc_provider" {
  type        = bool
  default     = true
  description = "AWS allows only one OIDC provider per URL. Set to false if token.actions.githubusercontent.com is already registered in this account (check with `aws iam list-open-id-connect-providers`)."
}
