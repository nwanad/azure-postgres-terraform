
output "resource_group_name" {
  value = data.azurerm_resource_group.dev.name
}

output "vnet_id" {
  value = module.networking.vnet_id
}

output "vnet_name" {
  value = module.networking.vnet_name
}

output "postgresql_subnet_id" {
  value = module.networking.postgresql_subnet_id
}

output "management_subnet_id" {
  value = module.networking.management_subnet_id
}

output "private_dns_zone_id" {
  value = module.private_dns.private_dns_zone_id
}

output "private_dns_zone_name" {
  value = module.private_dns.private_dns_zone_name
}
