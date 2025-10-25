output "backend_config" {
  value = {
   
    storage_account_name = azurerm_storage_account.tfstate_sa.name
    container_name       = azurerm_storage_container.tfstate_container.name
    key                  = "terraform.tfstate"
  }
  description = "Values needed for backend configuration"
}
