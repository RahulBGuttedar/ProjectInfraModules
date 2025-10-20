resource "azurerm_postgresql_flexible_server" "postgresql" {
  name                   = var.server_name
  resource_group_name    = var.resource_group_name
  location               = var.location
  administrator_login    = var.administrator_login
  administrator_password = var.administrator_password

  sku_name   = var.sku_name
  version    = "13"
  storage_mb = 32768

  backup_retention_days = 7
  geo_redundant_backup_enabled = false

  tags = {
    Environment = "DevOps"
  }
}

output "postgresql_server_name" {
  value = azurerm_postgresql_flexible_server.postgresql.name
}

output "postgresql_server_id" {
  value = azurerm_postgresql_flexible_server.postgresql.id
}

output "postgresql_server_fqdn" {
  value = azurerm_postgresql_flexible_server.postgresql.fqdn
}