
output "vnet_id" {
  description = "Virtual network ID"
  value       = azurerm_virtual_network.this.id
}

output "vnet_name" {
  description = "Virtual network name"
  value       = azurerm_virtual_network.this.name
}

output "postgresql_subnet_id" {
  description = "PostgreSQL delegated subnet ID"
  value       = azurerm_subnet.postgresql.id
}

output "management_subnet_id" {
  description = "Management subnet ID"
  value       = azurerm_subnet.management.id
}

output "postgresql_nsg_id" {
  description = "PostgreSQL network security group ID"
  value       = azurerm_network_security_group.postgresql.id
}

output "management_nsg_id" {
  description = "Management network security group ID"
  value       = azurerm_network_security_group.management.id
}
