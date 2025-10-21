output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}

output "storage_account_id" {
  value = module.storage_account.storage_account_id
}

output "container_registry_login_server" {
  value = module.container_registry.login_server
}

output "key_vault_uri" {
  value = module.key_vault.vault_uri
}

output "vm_id" {
  value = module.virtual_machine.vm_id
}
