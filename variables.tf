variable "subscription_id" {
  type = string
  description = "Azure subscription id"
}

variable "location" {
  type = string
  default = "Central India"
}

variable "resource_group_name" {
  type = string
  default = "rg-yw-project"
}
