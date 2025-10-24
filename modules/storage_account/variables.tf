variable "rg_name" {
  description = "Name of the resource group to store backend"
  type        = string
}

variable "rg_location" {
  description = "Azure region to deploy resources"
  type        = string
}

variable "storage_account_prefix" {
  description = "Prefix for storage account name (will be made unique automatically)"
  type        = string
}

variable "container_name" {
  description = "Name of the blob container to store Terraform state"
  type        = string
}
