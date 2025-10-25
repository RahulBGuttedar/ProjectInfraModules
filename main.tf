resource "azurerm_resource_group" "aks_rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_resource_group" "vm_rg" {
  name     = "rg-vm-warrior"
  location = "eastus"  # choose a region with available capacity
}

######## VM #########

module "virtual_machine" {
  source              = "./modules/virtual_machine"
  resource_group_name = azurerm_resource_group.vm_rg.name
  location            = azurerm_resource_group.vm_rg.location
  vnet_name           = var.vnet_name
  address_space       = var.address_space
  subnet_name         = var.subnet_name
  address_prefix      = var.address_prefix
  nsg_name            = var.nsg_name
  pubipname           = var.pubipname
  allocationMethod    = var.allocationMethod
  nic_name            = var.nic_name
  ipconfigname        = var.ipconfigname
  vmname_linux        = var.vmname_linux
  computer_name       = var.computer_name
  admin_user          = var.admin_user
  admin_pass          = var.admin_pass
  size                = var.size
  image               = var.image
}


# Storage Account

module "storage_account" {
  source                 = "./modules/storage_account"
  location            = azurerm_resource_group.aks_rg.location
  resource_group_name = azurerm_resource_group.aks_rg.name
  storage_account_prefix = var.storage_account_prefix
  container_name         = var.container_name
}

# ACR

module "container_registry" {
  source = "./modules/container_registry"
  resource_group_name = azurerm_resource_group.aks_rg.name
  location            = azurerm_resource_group.aks_rg.location
  container_registry_name = var.container_registry_name
  georeplication_location = var.georeplication_location

}

#### key vault #######

module "key_vault" {
  source              = "./modules/key_vault"
  resource_group_name = azurerm_resource_group.aks_rg.name
  location            = azurerm_resource_group.aks_rg.location
  keyvault_name       = var.keyvault_name
  tenant_id           = var.tenant_id
  sku_name            = var.sku_name
  object_id           = var.object_id
}

###### AKS ##########

module "aks" {
  source              = "./modules/aks"
  prefix              = var.prefix
  resource_group_name = azurerm_resource_group.aks_rg.name
  location            = azurerm_resource_group.aks_rg.location
  node_count          = var.node_count
  node_vm_size        = var.node_vm_size
  kubernetes_version  = var.kubernetes_version
}
