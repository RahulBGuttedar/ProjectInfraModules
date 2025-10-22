variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "vm_name" { type = string }
variable "vm_size" {
  description = "Size of the virtual machine"
  type        = string
  default     = "Standard_D2s_v3"
}

variable "network_interface_id" { type = string }
variable "admin_username" { type = string }
variable "admin_password" { type = string }
variable "image" {
  description = "Image details for VM"
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })

  default = {
  publisher = "Canonical"
  offer     = "0001-com-ubuntu-server-jammy"
  sku       = "22_04-lts-gen2"
  version   = "latest"
}
}