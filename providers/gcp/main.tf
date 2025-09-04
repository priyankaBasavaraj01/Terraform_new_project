
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
}

resource "google_service_account" "prisma" {
  account_id   = var.service_account_id
  display_name = "Prisma Cloud Discovery"
}

resource "google_project_iam_member" "bindings" {
  for_each = toset(var.roles)
  project  = var.project_id
  role     = each.value
  member   = "serviceAccount:${google_service_account.prisma.email}"
}

resource "google_service_account_key" "prisma" {
  service_account_id = google_service_account.prisma.name
  keepers = {
    sa = google_service_account.prisma.name
  }
}

output "service_account_email" {
  value = google_service_account.prisma.email
}

output "service_account_key_json" {
  value     = base64decode(google_service_account_key.prisma.private_key)
  sensitive = true
}
