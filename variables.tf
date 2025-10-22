variable "subscription_id" {
  type = string
  description = "Azure subscription id"
}

variable "location" {
  type = string
  default = "Central India"
}

variable "resource_group_name" {
  type = string
  default = "rg-yw-project"
}

#############################
# General Configuration
#############################

variable "rg_name" {
  description = "Name of the resource group"
  type        = string
  default     = "demo-rg"
}

variable "rg_location" {
  description = "Azure region for resource group"
  type        = string
  default     = "eastus"
}

#############################
# Networking Configuration
#############################

variable "address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "address_prefix" {
  description = "Address prefix for subnet(s)"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

#############################
# AKS (Azure Kubernetes Service)
#############################

variable "aks_name" {
  description = "Name of the AKS cluster"
  type        = string
  default     = "demo-aks"
}

variable "aks_location" {
  description = "Region where AKS cluster will be created"
  type        = string
  default     = "eastus"
}

variable "dns_prefix" {
  description = "DNS prefix for the AKS cluster"
  type        = string
  default     = "demoaks"
}

variable "node_count" {
  description = "Number of nodes in the AKS cluster"
  type        = number
  default     = 3
}

variable "node_vm_size" {
  description = "Size of the AKS node VMs"
  type        = string
  default     = "Standard_DS2_v2"
}

#############################
# Authentication / Admin
#############################

variable "admin_user" {
  description = "Admin username for AKS or VMs"
  type        = string
  default     = "azureadmin"
}

variable "admin_pass" {
  description = "Admin password for AKS or VMs"
  type        = string
  sensitive   = true
  default     = null
}

#############################
# Azure Storage & Registry
#############################

variable "storage_account_name" {
  description = "Name of the Azure Storage Account"
  type        = string
  default     = "demostorageacct"
}

variable "registry_name" {
  description = "Name of the Azure Container Registry"
  type        = string
  default     = "demoregistry"
}

variable "sku" {
  description = "SKU tier for Azure services (e.g., Basic, Standard, Premium)"
  type        = string
  default     = "Standard"
}

#############################
# Key Vault
#############################

variable "keyvault_name" {
  description = "Name of the Azure Key Vault"
  type        = string
  default     = "demokeyvault"
}

