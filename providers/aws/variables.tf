
variable "aws_account_id" {
  description = "The AWS account ID to onboard"
  type        = string
}

variable "prisma_external_id" {
  description = "External ID obtained from Prisma Cloud when creating the integration"
  type        = string
}

variable "prisma_aws_principal_arn" {
  description = "The AWS principal ARN Prisma will assume (from Prisma docs/UI)"
  type        = string
}

variable "role_name" {
  description = "Name of the IAM Role to create"
  type        = string
  default     = "PrismaCloudReadOnly"
}
