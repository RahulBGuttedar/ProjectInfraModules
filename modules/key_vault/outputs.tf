output "keyvault_id" {
  value       = azurerm_key_vault.kv.id
  description = "ID of the Key Vault"
}

output "keyvault_uri" {
  value       = azurerm_key_vault.kv.vault_uri
  description = "URI of the Key Vault"
}

output "keyvault_name" {
  value       = azurerm_key_vault.kv.name
  description = "Name of the Key Vault"
}
