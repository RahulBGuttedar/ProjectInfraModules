######## VM #########

rg_name           = "yamunaRG"
rg_location       = "central india"

vnet_name         = "yamunaVnet"
address_space     = ["10.4.0.0/16"]

subnet_name       = "yamunaSubnet"
address_prefix    = ["10.4.1.0/24"]

pubipname         = "publicIp"
allocationMethod  = "Static"

nsg_name          = "nsg_yamuna"
nic_name          = "nic_yamuna"
ipconfigname      = "ipname1"
size              = "Standard_D2ads_v5"

image = {
  publisher = "Canonical"
  offer     = "0001-com-ubuntu-server-jammy"
  sku       = "22_04-lts-gen2"
  version   = "latest"
}

vmname_linux   = "VM1"
computer_name  = "vm1"
admin_user     = "yamuna"
admin_pass     = "Yamuna@123"

#######AKS###########

prefix              = "yamuna-react-aks"
resource_group_name = "rg-aks-react"
location            = "Indonesia Central"
node_count          = 2
node_vm_size        = "Standard_E2as_v6"
kubernetes_version  = "1.32.7"


######Storage Account#######
rg_name                = "rg-tfstate"
location               = "eastus"
storage_account_prefix = "tfstate"
container_name         = "tfstate"

##### ACR ###########

resource_group_name       = "yamunaRG"
container_registry_name   = "yamunaACR"
georeplication_location   = "East Asia"


####### key vault #####

resource_group_name = "yamunaRG"
keyvault_name       = "yamunaWarriorKey123"
tenant_id           = "2733fa4c-a71e-48e7-a836-12c357df6e85"
sku_name            = "standard"
object_id           = "5a6243f0-d76e-44bd-b444-46462d3ace1b"
