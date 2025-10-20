resource "azurerm_storage_account" "sa" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  
  tags = {
    environment = "dev"
    project     = "epic"
  }
}

output "storage_account_id" {
  value = azurerm_storage_account.sa.id
}

output "storage_account_primary_endpoint" {
  value = azurerm_storage_account.sa.primary_blob_endpoint
}
