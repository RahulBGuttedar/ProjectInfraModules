resource "azurerm_resource_group" "tfstate_rg" {
  name     = var.rg_name
  location = var.location
}

resource "random_integer" "rand" {
  min = 10000
  max = 99999
}

resource "azurerm_storage_account" "tfstate_sa" {
  name                     = lower("${var.storage_account_prefix}${random_integer.rand.result}")
  resource_group_name      = azurerm_resource_group.tfstate_rg.name
  location                 = azurerm_resource_group.tfstate_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  allow_blob_public_access = false

  tags = {
    environment = "terraform-backend"
  }
}

resource "azurerm_storage_container" "tfstate_container" {
  name                  = var.container_name
  storage_account_name  = azurerm_storage_account.tfstate_sa.name
  container_access_type = "private"
}
