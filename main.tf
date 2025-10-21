resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.rg_location
}

# simple vnet and subnet used by VM module
resource "azurerm_virtual_network" "vnet" {
  name                = "${var.resource_group_name}-vnet"
  address_space       = var.address_space
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_subnet" "subnet" {
  name                 = "subnet-1"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.address_prefix
}

# Create a NIC for VM module
resource "azurerm_network_interface" "nic" {
  name                = "${var.resource_group_name}-nic"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

module "storage_account" {
  source = "./modules/storage_account"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  storage_account_name = "${var.resource_group_name}sa"
}

module "container_registry" {
  source = "./modules/container_registry"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  registry_name       = "${var.resource_group_name}acr"
  sku                 = "Basic"
}

module "key_vault" {
  source = "./modules/key_vault"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  keyvault_name       = "${var.resource_group_name}-kv"
}

module "virtual_machine" {
  source = "./modules/virtual_machine"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vm_name             = "${var.resource_group_name}-vm"
  admin_username      = var.admin_user
  admin_password      = var.admin_pass 
  network_interface_id = azurerm_network_interface.nic.id
}

# 6. AKS - in northeurope region for better quota availability
module "aks" {
  source              = "./modules/aks"
  resource_group_name = var.resource_group_name
  location            = var.aks_location
  aks_name            = var.aks_name
  dns_prefix          = var.dns_prefix
  node_count          = var.node_count
  node_vm_size        = var.node_vm_size
}

