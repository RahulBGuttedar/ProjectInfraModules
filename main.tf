resource "azurerm_resource_group" "aks_rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_resource_group" "tfstate_rg" {
  name     = var.rg_name
  location = var.rg_location
}


######## VM #########

resource "azurerm_virtual_network" "example" {
  name                = var.vnet_name
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name
  address_space       = var.address_space
}

resource "azurerm_subnet" "example" {
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.tfstate_rg.name
  virtual_network_name = azurerm_virtual_network.example.name
  address_prefixes     = var.address_prefix
}

resource "azurerm_network_security_group" "example" {
  name                = var.nsg_name
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name

  security_rule {
    name                       = "ssh"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "http"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "sonarqube"
    priority                   = 120
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "9000"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_public_ip" "example" {
  name                = var.pubipname
  resource_group_name = azurerm_resource_group.tfstate_rg.name
  location            = azurerm_resource_group.tfstate_rg.location
  allocation_method   = var.allocationMethod
}

resource "azurerm_network_interface" "example" {
  name                = var.nic_name
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name

  ip_configuration {
    name                          = var.ipconfigname
    subnet_id                     = azurerm_subnet.example.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.example.id
  }
}

resource "azurerm_network_interface_security_group_association" "example" {
  network_interface_id      = azurerm_network_interface.example.id
  network_security_group_id = azurerm_network_security_group.example.id
}


module "virtual_machine" {
  source            = "./modules/virtual_machine"
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name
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
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name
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
