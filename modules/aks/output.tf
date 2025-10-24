output "resource_group_name" {
  value       = azurerm_resource_group.aks_rg.name
  description = "Name of the created Resource Group"
}

output "aks_cluster_name" {
  value       = azurerm_kubernetes_cluster.aks.name
  description = "Name of the AKS cluster"
}

output "kube_config" {
  value       = azurerm_kubernetes_cluster.aks.kube_config_raw
  description = "Kube config to access the cluster"
  sensitive   = true
}
