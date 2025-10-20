#################################################
# Resource Group - Already exists, commented out
#################################################
# resource "azurerm_resource_group" "rg" {
#   name     = var.resource_group_name
#   location = var.location
# }

#################################################
# Modules
#################################################

# 1. Network
module "network" {
  source              = "./modules/network"
  resource_group_name = var.resource_group_name
  location            = var.location
  vnet_name           = var.vnet_name
  subnet_name         = var.subnet_name
  nsg_name            = var.nsg_name
}

# 2. Storage
module "storage" {
  source               = "./modules/storage"
  resource_group_name  = var.resource_group_name
  location             = var.location
  storage_account_name = var.storage_account_name
}

# 3. Key Vault
module "keyvault" {
  source              = "./modules/keyvault"
  resource_group_name = var.resource_group_name
  location            = var.location
  keyvault_name       = var.keyvault_name
}

# 4. Log Analytics
module "loganalytics" {
  source              = "./modules/loganalytics"
  resource_group_name = var.resource_group_name
  location            = var.location
  log_analytics_name  = var.log_analytics_name
}

# 5. Container Registry (ACR)
module "acr" {
  source              = "./modules/acr"
  resource_group_name = var.resource_group_name
  location            = var.location
  acr_name            = var.acr_name
}

# 6. AKS - in northeurope region for better quota availability
module "aks" {
  source              = "./modules/aks"
  resource_group_name = var.resource_group_name
  location            = var.aks_location
  aks_name            = var.aks_name
  dns_prefix          = "aks-devopsepic"
  node_count          = 2
  node_vm_size        = "Standard_D2_v3"
}