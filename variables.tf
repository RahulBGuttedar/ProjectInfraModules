variable "subscription_id" {
  type = string
  description = "Azure subscription id"
}

variable "rg_location" {
  type = string
  default = "Central India"
}

variable "rg_name" {
  type = string
  default = "rg-yw-project"
}
