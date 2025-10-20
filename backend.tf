terraform {
  backend "azurerm" {
    resource_group_name  = "muzz"
    storage_account_name = "rgstoragebackend"
    container_name       = "rgbackend"
    key                  = "infra.tfstate"
  }
}
