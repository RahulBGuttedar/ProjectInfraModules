variable "resource_group_name" {
  description = "The name of the resource group in which to create the storage account"
  type        = string
}

variable "location" {
  description = "The Azure location where the storage account will be created"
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
