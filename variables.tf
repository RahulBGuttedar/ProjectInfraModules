#############################
# AKS (Azure Kubernetes Service)
#############################

variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "prefix" {
  description = "Prefix used for resource naming."
  type        = string
}

variable "aks_location" {
  description = "Azure region where resources will be deployed."
  type        = string
}

variable "node_count" {
  description = "Number of nodes in the default node pool."
  type        = number
}

variable "node_vm_size" {
  description = "VM size for AKS nodes."
  type        = string
}

variable "kubernetes_version" {
  description = "AKS Kubernetes version."
  type        = string
}


#############################
# Azure Storage 
#############################

variable "rg_name" {
  type        = string
  description = "Name of the resource group to store backend"
}

variable "location" {
  type        = string
  description = "Azure region to deploy resources"
}

variable "storage_account_prefix" {
  type        = string
  description = "Prefix for storage account name"
}

variable "container_name" {
  type        = string
  description = "Name of the blob container"
}

#############################
# Key Vault
#############################

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "keyvault_name" {
  type        = string
  description = "Name of the Azure Key Vault"
}

variable "tenant_id" {
  type        = string
  description = "Azure Tenant ID"
}

variable "sku_name" {
  type        = string
  description = "SKU for Key Vault"
}

variable "object_id" {
  type        = string
  description = "AAD Object ID for access policy"
}

####### ACR #######

variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "container_registry_name" {
  type        = string
  description = "Name of the Azure Container Registry"
}

variable "georeplication_location" {
  type        = string
  description = "Location for geo-replication"
}
