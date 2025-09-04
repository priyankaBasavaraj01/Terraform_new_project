
variable "name" {
  description = "Friendly name of the cloud account in Prisma Cloud"
  type        = string
}

variable "account_type" {
  description = "One of: aws, azure, gcp"
  type        = string
}

variable "account_id" {
  description = "AWS account ID, Azure subscription ID, or GCP project ID"
  type        = string
}

variable "account_description" {
  description = "Optional description shown in Prisma"
  type        = string
  default     = null
}

variable "enabled" {
  description = "Whether the account is enabled in Prisma"
  type        = bool
  default     = true
}

# AWS specifics
variable "aws_role_arn" {
  description = "IAM Role ARN for Prisma to assume"
  type        = string
  default     = null
}

variable "aws_external_id" {
  description = "External ID configured on the IAM Role"
  type        = string
  default     = null
}

# Azure specifics
variable "azure_tenant_id" {
  description = "Azure tenant ID"
  type        = string
  default     = null
}

variable "azure_client_id" {
  description = "App registration (client) ID"
  type        = string
  default     = null
}

variable "azure_client_secret" {
  description = "Client secret for the app registration"
  type        = string
  default     = null
  sensitive   = true
}

# GCP specifics
variable "gcp_credentials_json" {
  description = "JSON contents of the GCP service account key"
  type        = string
  default     = null
  sensitive   = true
}
