
output "app_client_id" {
  value = azuread_application.prisma.application_id
}

output "app_client_secret" {
  value     = azuread_application_password.prisma.value
  sensitive = true
}

output "tenant_id" {
  value = var.tenant_id
}

output "subscription_id" {
  value = var.subscription_id
}
