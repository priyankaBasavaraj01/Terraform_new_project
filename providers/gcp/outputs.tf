
output "sa_email" {
  value = google_service_account.prisma.email
}

output "sa_key_json" {
  value     = base64decode(google_service_account_key.prisma.private_key)
  sensitive = true
}
