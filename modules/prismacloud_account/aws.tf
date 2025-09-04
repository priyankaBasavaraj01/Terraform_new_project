
# AWS account onboarding to Prisma Cloud
resource "prismacloud_cloud_account_v2" "this" {
  count               = var.account_type == "aws" ? 1 : 0
  name                = var.name
  account_id          = var.account_id
  description         = var.account_description
  enabled             = var.enabled
  cloud_type          = "aws"
  aws                 = {
    role_arn   = var.aws_role_arn
    external_id= var.aws_external_id
  }
}
