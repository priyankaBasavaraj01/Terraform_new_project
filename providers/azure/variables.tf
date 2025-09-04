
variable "subscription_id" { type = string }
variable "tenant_id"       { type = string }
variable "app_name"        {

  type = string  
default = "prisma-cloud-app" 
}
variable "rbac_role_ids" {
  description = "Azure built-in role IDs or names to assign at subscription (e.g., Reader, Security Reader)"
  type        = list(string)
  default     = ["Reader"]
}