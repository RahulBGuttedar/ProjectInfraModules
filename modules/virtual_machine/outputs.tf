output "vm_ip" {
  value       = azurerm_public_ip.example.ip_address
  description = "Public IP of the VM"
}

output "ansible_inventory" {
  value = <<EOT
[web]
${azurerm_public_ip.example.ip_address} ansible_user=${var.admin_user} ansible_ssh_pass=${var.admin_pass}
EOT
  description = "Ansible inventory file content for VM provisioning"
}

output "subnet_id" {
  value = azurerm_subnet.example.id    
}

output "nic_id" {
  value = azurerm_network_interface.example.id
}
