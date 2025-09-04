
output "prisma_account_id" {
  description = "The Prisma Cloud internal ID of the cloud account"
  value       = try(prismacloud_cloud_account_v2.this.id, null)
}
