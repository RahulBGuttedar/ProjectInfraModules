######## VM #########

module "virtual_machine" {
  source            = "./modules/virtual_machine"
  rg_name           = var.rg_name
  rg_location       = var.rg_location
  vnet_name         = var.vnet_name
  address_space     = var.address_space
  subnet_name       = var.subnet_name
  address_prefix    = var.address_prefix
  pubipname         = var.pubipname
  allocationMethod  = var.allocationMethod
  nsg_name          = var.nsg_name
  nic_name          = var.nic_name
  ipconfigname      = var.ipconfigname
  size              = var.size
  image             = var.image
  vmname_linux      = var.vmname_linux
  computer_name     = var.computer_name
  admin_user        = var.admin_user
  admin_pass        = var.admin_pass
}

# Storage Account

module "storage_account" {
  source                 = "./modules/storage_account"
  rg_name                = var.rg_name
  rg_location            = var.rg_location
  storage_account_prefix = var.storage_account_prefix
  container_name         = var.container_name
}

# ACR

module "container_registry" {
  source = "./modules/container_registry"
  resource_group_name     = var.resource_group_name
  location 	          = var.location
  container_registry_name = var.container_registry_name
  georeplication_location = var.georeplication_location

}

#### key vault #######

module "key_vault" {
  source              = "./modules/key_vault"
  resource_group_name = var.resource_group_name
  location            = var.location
  keyvault_name       = var.keyvault_name
  tenant_id           = var.tenant_id
  sku_name            = var.sku_name
  object_id           = var.object_id
}

###### AKS ##########

module "aks" {
  source              = "./modules/aks"
  prefix              = var.prefix
  resource_group_name = var.resource_group_name
  location            = var.location
  node_count          = var.node_count
  node_vm_size        = var.node_vm_size
  kubernetes_version  = var.kubernetes_version
}
