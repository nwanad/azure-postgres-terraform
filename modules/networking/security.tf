
# ============================================================
# PostgreSQL Network Security Group
# ============================================================

resource "azurerm_network_security_group" "postgresql" {
  name                = "nsg-${var.postgresql_subnet_name}"
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = var.tags
}

# Allow PostgreSQL connections from the management subnet.

resource "azurerm_network_security_rule" "postgresql_from_management" {
  name                         = "Allow-PostgreSQL-From-Management"
  priority                     = 100
  direction                    = "Inbound"
  access                       = "Allow"
  protocol                     = "Tcp"
  source_port_range            = "*"
  destination_port_range       = "5432"
  source_address_prefixes      = var.management_subnet_prefixes
  destination_address_prefixes = var.postgresql_subnet_prefixes

  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.postgresql.name
}

# Allow PostgreSQL communication within the delegated subnet.
# Required for internal database and HA communication.

resource "azurerm_network_security_rule" "postgresql_internal" {
  name                         = "Allow-PostgreSQL-Internal"
  priority                     = 110
  direction                    = "Inbound"
  access                       = "Allow"
  protocol                     = "Tcp"
  source_port_range            = "*"
  destination_port_range       = "5432"
  source_address_prefixes      = var.postgresql_subnet_prefixes
  destination_address_prefixes = var.postgresql_subnet_prefixes

  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.postgresql.name
}

# Deny unauthorized PostgreSQL connections.

resource "azurerm_network_security_rule" "postgresql_deny_unauthorized" {
  name                         = "Deny-Unauthorized-PostgreSQL"
  priority                     = 4000
  direction                    = "Inbound"
  access                       = "Deny"
  protocol                     = "Tcp"
  source_port_range            = "*"
  destination_port_range       = "5432"
  source_address_prefix        = "*"
  destination_address_prefixes = var.postgresql_subnet_prefixes

  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.postgresql.name
}

# Associate the PostgreSQL NSG with the delegated subnet.

resource "azurerm_subnet_network_security_group_association" "postgresql" {
  subnet_id                 = azurerm_subnet.postgresql.id
  network_security_group_id = azurerm_network_security_group.postgresql.id
}

# ============================================================
# Management Network Security Group
# ============================================================

resource "azurerm_network_security_group" "management" {
  name                = "nsg-${var.management_subnet_name}"
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = var.tags
}

# Block direct inbound RDP access.

resource "azurerm_network_security_rule" "management_deny_rdp" {
  name                         = "Deny-Inbound-RDP"
  priority                     = 100
  direction                    = "Inbound"
  access                       = "Deny"
  protocol                     = "Tcp"
  source_port_range            = "*"
  destination_port_range       = "3389"
  source_address_prefix        = "*"
  destination_address_prefixes = var.management_subnet_prefixes

  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.management.name
}

# Block direct inbound SSH access.

resource "azurerm_network_security_rule" "management_deny_ssh" {
  name                         = "Deny-Inbound-SSH"
  priority                     = 110
  direction                    = "Inbound"
  access                       = "Deny"
  protocol                     = "Tcp"
  source_port_range            = "*"
  destination_port_range       = "22"
  source_address_prefix        = "*"
  destination_address_prefixes = var.management_subnet_prefixes

  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.management.name
}

# Associate the management NSG with the management subnet.

resource "azurerm_subnet_network_security_group_association" "management" {
  subnet_id                 = azurerm_subnet.management.id
  network_security_group_id = azurerm_network_security_group.management.id
}
