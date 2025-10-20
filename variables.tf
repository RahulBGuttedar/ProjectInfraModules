variable "location" {
  default = "westeurope"
}

variable "aks_location" {
  type    = string
  default = "northeurope"
  description = "Location for AKS cluster (separate from other resources)"
}

variable "resource_group_name" {
  default = "rg-devops-epic"
}

variable "acr_name" {
  default = "acrdevopsepic2025"
}

variable "vnet_name" {
  default = "vnet-devops"
}

variable "subnet_name" {
  default = "subnet-devops"
}

variable "nsg_name" {
  default = "nsg-devops"
}

variable "keyvault_name" {
  default = "kv-devopsepic-v2"
}

variable "log_analytics_name" {
  default = "law-devopsepic"
}

variable "aks_name" {
  default = "aks-devopsepic"
}

variable "storage_account_name" {
  default = "stdevopsepic2025"
}

variable "subscription_id" {
  default = "a2ff784e-5485-4d94-b0f2-2aca928a9bd0"
}

variable "tenant_id" {
  default = "16381f00-75e6-4ed8-8bc5-4b4f6206e320"
}

variable "client_id" {
  default = "6b11af38-5111-41d4-b7ba-7c2e6221c4e2"
}

variable "client_secret" {
  default = "9bcf325d-a29a-45de-8c47-c4266504a27a"
}

variable "postgres_user" {
  type    = string
  default = "citus"
}

variable "postgres_password" {
  type      = string
  default   = "citus"
  sensitive = true
}