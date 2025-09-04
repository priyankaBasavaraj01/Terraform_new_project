
terraform {
  required_providers {
    prismacloud = {
      source  = "PaloAltoNetworks/prismacloud"
      version = ">= 1.5.0"
    }
    aws = { source = "hashicorp/aws" }
    azurerm = { source = "hashicorp/azurerm" }
    azuread = { source = "hashicorp/azuread" }
    google = { source = "hashicorp/google" }
  }
}

# Prismacloud provider reads from a local JSON file (see prisma/.prismacloud_auth.json)
provider "prismacloud" {
  json_config_file = "${path.module}/../../..//prisma/.prismacloud_auth.json"
}

# --- AWS ---
module "aws_role" {
  source                 = "../../../providers/aws"
  aws_account_id         = var.aws_account_id
  prisma_external_id     = var.aws_prisma_external_id
  prisma_aws_principal_arn = var.aws_prisma_principal_arn
}

module "prisma_aws" {
  source              = "../../../modules/prismacloud_account"
  account_type        = "aws"
  name                = var.aws_name
  account_id          = var.aws_account_id
  account_description = "AWS account onboarded via Terraform"
  aws_role_arn        = module.aws_role.role_arn
  aws_external_id     = var.aws_prisma_external_id
}

# --- Azure ---
module "azure_sp" {
  source         = "../../../providers/azure"
  subscription_id = var.azure_subscription_id
  tenant_id       = var.azure_tenant_id
  app_name        = var.azure_app_name
  rbac_role_ids   = var.azure_roles
}

module "prisma_azure" {
  source              = "../../../modules/prismacloud_account"
  account_type        = "azure"
  name                = var.azure_name
  account_id          = var.azure_subscription_id
  account_description = "Azure subscription onboarded via Terraform"
  azure_tenant_id     = var.azure_tenant_id
  azure_client_id     = module.azure_sp.app_client_id
  azure_client_secret = module.azure_sp.app_client_secret
}

# --- GCP ---
module "gcp_sa" {
  source        = "../../../providers/gcp"
  project_id    = var.gcp_project_id
  roles         = var.gcp_roles
}

module "prisma_gcp" {
  source              = "../../../modules/prismacloud_account"
  account_type        = "gcp"
  name                = var.gcp_name
  account_id          = var.gcp_project_id
  account_description = "GCP project onboarded via Terraform"
  gcp_credentials_json = module.gcp_sa.sa_key_json
}

output "aws_role_arn" { value = module.aws_role.role_arn }
output "azure_client_id" { value = module.azure_sp.app_client_id }
output "gcp_service_account" { value = module.gcp_sa.sa_email }



variable "aws_name" { type = string }
variable "aws_account_id" { type = string }
variable "aws_prisma_external_id" { type = string }
variable "aws_prisma_principal_arn" { type = string }

variable "azure_name" { type = string }
variable "azure_tenant_id" { type = string }
variable "azure_subscription_id" { type = string }
variable "azure_app_name" { type = string }
variable "azure_roles" { type = list(string) }

variable "gcp_name" { type = string }
variable "gcp_project_id" { type = string }
variable "gcp_roles" { type = list(string) }
