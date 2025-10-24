######## VM #########

rg_name           = "warriorRG"
rg_location       = "East US 2"

vnet_name         = "warriorVnet"
address_space     = ["10.6.0.0/16"]

subnet_name       = "yamunaSubnet"
address_prefix    = ["10.6.1.0/24"]

pubipname         = "publicIpwarrior"
allocationMethod  = "Static"

nsg_name          = "nsg_warrior"
nic_name          = "nic_warrior"
ipconfigname      = "ipname12"
size              = "Standard_D2ads_v5"

image = {
  publisher = "Canonical"
  offer     = "0001-com-ubuntu-server-jammy"
  sku       = "22_04-lts-gen2"
  version   = "latest"
}

vmname_linux   = "VM2"
computer_name  = "vm2"
admin_user     = "yamuna"
admin_pass     = "Yamuna@123"

#######AKS###########

prefix              = "warrior-react"
resource_group_name = "rg-aks-reactwr"
aks_location            = "South Central US"
node_count          = 2
node_vm_size        = "Standard_E2as_v6"
kubernetes_version  = "1.32.7"


######Storage Account#######
rg_name                = "rg-tfstate"
storage_account_prefix = "tfstate"
container_name         = "tfstate"

##### ACR ###########

container_registry_name   = "WarriorACR"
georeplication_location   = "East Asia"


####### key vault #####

keyvault_name       = "WarriorKey123"
tenant_id           = "2733fa4c-a71e-48e7-a836-12c357df6e85"
sku_name            = "standard"
object_id           = "5a6243f0-d76e-44bd-b444-46462d3ace1b"
