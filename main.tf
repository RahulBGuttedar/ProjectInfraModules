resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# simple vnet and subnet used by VM module
resource "azurerm_virtual_network" "vnet" {
  name                = "${var.resource_group_name}-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_subnet" "subnet" {
  name                 = "subnet-1"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.1.0/24"]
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
  admin_username      = "azureuser"
  admin_password      = "ChangeMe123!" # replace with sensitive var or use SSH keys
  network_interface_id = azurerm_network_interface.nic.id
}
