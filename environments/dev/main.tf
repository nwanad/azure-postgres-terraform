
data "azurerm_resource_group" "dev" {
  name = var.resource_group_name
}

module "networking" {
  source = "../../modules/networking"

  resource_group_name = data.azurerm_resource_group.dev.name
  location            = var.location

  vnet_name          = var.vnet_name
  vnet_address_space = var.vnet_address_space

  postgresql_subnet_name     = var.postgresql_subnet_name
  postgresql_subnet_prefixes = var.postgresql_subnet_prefixes

  management_subnet_name     = var.management_subnet_name
  management_subnet_prefixes = var.management_subnet_prefixes

  tags = var.tags
}

module "private_dns" {
  source = "../../modules/private-dns"

  resource_group_name   = data.azurerm_resource_group.dev.name
  private_dns_zone_name = var.private_dns_zone_name
  vnet_link_name        = var.vnet_link_name
  vnet_id               = module.networking.vnet_id

  tags = var.tags
}
