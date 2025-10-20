output "vnet_id" {
  value = module.network.vnet_id
}

output "subnet_id" {
  value = module.network.subnet_id
}

output "acr_login_server" {
  value = module.acr.acr_login_server
}

output "keyvault_uri" {
  value = module.keyvault.keyvault_uri
}

output "log_analytics_id" {
  value = module.loganalytics.log_analytics_id
}

output "aks_cluster_name" {
  value = module.aks.aks_name
}

output "aks_cluster_id" {
  value = module.aks.aks_id
}

output "storage_account_id" {
  value = module.storage.storage_account_id
}

output "storage_account_primary_endpoint" {
  value = module.storage.storage_account_primary_endpoint
}