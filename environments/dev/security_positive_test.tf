# POSITIVE SECURITY REGRESSION TEST
# TEST CONFIGURATION ONLY - DO NOT DEPLOY
# Purpose: Validate Checkov acceptance of secure infrastructure.

resource "azurerm_network_security_group" "checkov_positive_test" {
  name                = "nsg-checkov-positive-test"
  location            = "East US"
  resource_group_name = "rg-checkov-test"

  security_rule {
    name                       = "AllowPrivatePostgreSQL"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "5432"
    source_address_prefix      = "10.10.1.0/24"
    destination_address_prefix = "10.10.2.0/24"
  }

  security_rule {
    name                       = "DenyAllOtherInbound"
    priority                   = 4096
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    Environment = "Test"
    Purpose     = "CheckovPositiveRegression"
    ManagedBy   = "Terraform"
    Deployment  = "Prohibited"
  }
}