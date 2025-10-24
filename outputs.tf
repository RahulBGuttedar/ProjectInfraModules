
###AKS#####

output "resource_group_name" {
  value = module.aks.resource_group_name
}

output "aks_cluster_name" {
  value = module.aks.aks_cluster_name
}

output "kube_config" {
  value     = module.aks.kube_config
  sensitive = true
}

#####Storage Account ####

output "backend_config" {
  value       = module.storage_account.backend_config
  description = "Backend config for remote state"
}

###### ACR ######

output "acr_login_server" {
  value       = module.container_registry.acr_login_server
  description = "Login server URL of the ACR"
}

#### Key Vault ######

output "keyvault_id" {
  value       = module.key_vault.keyvault_id
  description = "ID of the Key Vault"
}

output "keyvault_uri" {
  value       = module.key_vault.keyvault_uri
  description = "URI of the Key Vault"
}

output "keyvault_name" {
  value       = module.key_vault.keyvault_name
  description = "Name of the Key Vault"
}


##### VM #########

output "vm_ip" {
  value       = module.virtual_machine.vm_ip
  description = "Public IP of the VM"
}

output "ansible_inventory" {
  value       = module.virtual_machine.ansible_inventory
  description = "Ansible inventory for provisioning"
  sensitive = true
}

