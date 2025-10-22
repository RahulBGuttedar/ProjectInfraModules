rg_name     = "yamunaRG"
rg_location = "central india"

vnet_name     = "yamunaVnet"
address_space = ["10.4.0.0/16"]

subnet_name    = "yamunaSubnet"
address_prefix = ["10.4.1.0/24"]

pubipname        = "publicIp"
allocationMethod = "Static"

nsg_name     = "nsg_yamuna"
nic_name     = "nic_yamuna"
ipconfigname = "ipname1"

computer_name = "vm1"

dns_prefix = "aks"
node_count = 2
node_vm_size = "Standard_DS2_v2"
