
variable "project_id" { type = string }
variable "service_account_id" {
  description = "Service account short ID (no domain)"
  type        = string
  default     = "prisma-cloud-discovery"
}
variable "roles" {
  description = "Project-level roles to grant"
  type        = list(string)
  default     = ["roles/viewer"]
}
