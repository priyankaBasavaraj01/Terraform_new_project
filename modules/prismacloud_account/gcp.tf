
# GCP project onboarding to Prisma Cloud
resource "prismacloud_cloud_account_v2" "this" {
  count               = var.account_type == "gcp" ? 1 : 0
  name                = var.name
  account_id          = var.account_id # project ID
  description         = var.account_description
  enabled             = var.enabled
  cloud_type          = "gcp"
  gcp                 = {
    json_credentials = var.gcp_credentials_json
  }
}
