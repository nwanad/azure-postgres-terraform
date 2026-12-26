
output "private_dns_zone_id" {
  description = "PostgreSQL private DNS zone ID"
  value       = azurerm_private_dns_zone.postgresql.id
}

output "private_dns_zone_name" {
  description = "PostgreSQL private DNS zone name"
  value       = azurerm_private_dns_zone.postgresql.name
}

output "vnet_link_id" {
  description = "Private DNS virtual network link ID"
  value       = azurerm_private_dns_zone_virtual_network_link.this.id
}
