variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "rg_name" {
  type        = string
  description = "Resource Group name"
}

variable "rg_location" {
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

