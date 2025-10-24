variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "container_registry_name" {
  description = "Name of the Azure Container Registry"
  type        = string
}

variable "georeplication_location" {
  description = "Location for geo-replication"
  type        = string
}

variable "location" {
  description = "Resource Group location"
  type        = string
}

