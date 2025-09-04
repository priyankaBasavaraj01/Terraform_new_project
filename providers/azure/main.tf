
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.100"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  tenant_id       = var.tenant_id
}

resource "azuread_application" "prisma" {
  display_name = var.app_name
}

resource "azuread_service_principal" "prisma" {
  client_id = azuread_application.prisma.application_id
}

resource "azuread_application_password" "prisma" {
  application_id = azuread_application.prisma.object_id
  display_name          = "prisma-client-secret"
  end_date    = "8760h" # 1 year
}

# Assign roles at subscription scope
data "azurerm_subscription" "current" {}

locals {
  sub_scope = "/subscriptions/${var.subscription_id}"
}

resource "azurerm_role_assignment" "rbac" {
  for_each           = toset(var.rbac_role_ids)
  scope              = local.sub_scope
  role_definition_id = can(regex("^/subscriptions/", each.value)) ? each.value : null
  role_definition_name = can(regex("^/subscriptions/", each.value)) ? null : each.value
  principal_id       = azuread_service_principal.prisma.object_id
}

output "client_id" {
  value = azuread_application.prisma.application_id
}

output "client_secret" {
  value     = azuread_application_password.prisma.value
  sensitive = true
}

output "tenant_id" {
  value = var.tenant_id
}

output "subscription_id" {
  value = var.subscription_id
}
