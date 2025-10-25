variable "rg_name" {
  type        = string
  description = "Resource Group name"
}

variable "rg_location" {
  type        = string
  description = "Resource Group location"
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
