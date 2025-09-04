
# Azure subscription onboarding to Prisma Cloud
resource "prismacloud_cloud_account_v2" "this" {
  count               = var.account_type == "azure" ? 1 : 0
  name                = var.name
  account_id          = var.account_id  # subscription ID
  description         = var.account_description
  enabled             = var.enabled
  cloud_type          = "azure"
  azure               = {
    tenant_id     = var.azure_tenant_id
    client_id     = var.azure_client_id
    client_secret = var.azure_client_secret
  }
}
