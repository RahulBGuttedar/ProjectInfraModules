variable "resource_group_name" {
  description = "Name of the resource group containing the Key Vault"
  type        = string
}

variable "keyvault_name" {
  description = "Name of the Azure Key Vault"
  type        = string
}

variable "tenant_id" {
  description = "Azure Tenant ID for Key Vault access"
  type        = string
}

variable "sku_name" {
  description = "SKU for the Key Vault (standard or premium)"
  type        = string
  default     = "standard"
}

variable "object_id" {
  description = "Azure AD Object ID for access policy"
  type        = string
}

variable "location" {
  description = "Location of the resource group containing the Key Vault"
  type        = string
}
