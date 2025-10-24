variable "rg_name" {
  type        = string
  description = "Resource Group name"
}

variable "rg_location" {
  type        = string
  description = "Resource Group location"
}



variable "vnet_name" {
  type        = string
  description = "Virtual Network name"
}

variable "address_space" {
  type        = list(string)
  description = "Address space for VNet"
}

variable "subnet_name" {
  type        = string
  description = "Subnet name"
}

variable "address_prefix" {
  type        = list(string)
  description = "Address prefix for subnet"
}

variable "pubipname" {
  type        = string
  description = "Public IP name"
}

variable "allocationMethod" {
  type        = string
  description = "IP Allocation Method"
}

variable "nsg_name" {
  type        = string
  description = "Network Security Group name"
}

variable "nic_name" {
  type        = string
  description = "Network Interface name"
}

variable "ipconfigname" {
  type        = string
  description = "IP configuration name"
}

variable "size" {
  type        = string
  description = "VM Size"
}

variable "image" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  description = "Image details for VM"
}

variable "vmname_linux" {
  type        = string
  description = "Linux VM name"
}

variable "computer_name" {
  type        = string
  description = "Computer hostname"
}

variable "admin_user" {
  type        = string
  description = "Linux admin username"
}

variable "admin_pass" {
  type        = string
  description = "Linux admin password"
  sensitive   = true
}
