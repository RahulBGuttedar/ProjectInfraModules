
resource "azurerm_key_vault" "kv" {
  name                        = var.keyvault_name
  location                    = var.location
  resource_group_name         = var.resource_group_name
  tenant_id                   = var.tenant_id
  sku_name                    = var.sku_name
  purge_protection_enabled    = true
  soft_delete_retention_days  = 90

  tags = {
    environment = "dev"
  }
}

// resource "azurerm_key_vault_access_policy" "policy" {
//   key_vault_id = azurerm_key_vault.kv.id
//   tenant_id    = var.tenant_id
//   object_id    = var.object_id

//   key_permissions = [
//     "Get",
//     "List",
//     "Create",
//   ]

//   secret_permissions = [
//     "Get",
//     "List",
//     "Set",
//   ]
// }
