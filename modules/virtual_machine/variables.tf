variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "location" {
  type        = string
  description = "Resource Group location"
}

variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "subnet_name" {
  type = string
}

variable "address_prefix" {
  type = list(string)
}

variable "nsg_name" {
  type = string
}

variable "pubipname" {
  type = string
}

variable "allocationMethod" {
  type    = string
  default = "Dynamic"
}

variable "nic_name" {
  type = string
}

variable "ipconfigname" {
  type = string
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
