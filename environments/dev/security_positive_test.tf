# SG-02 NEGATIVE SECURITY REGRESSION TEST
# TEST CONFIGURATION ONLY - DO NOT DEPLOY
# Purpose: Validate Checkov rejection of insecure infrastructure.

resource "azurerm_network_security_group" "checkov_positive_test" {
  name                = "nsg-checkov-positive-test"
  location            = "East US"
  resource_group_name = "rg-checkov-test"

  security_rule {
    name                       = "AllowPublicSSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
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
    Purpose     = "CheckovNegativeRegression"
    ManagedBy   = "Terraform"
    Deployment  = "Prohibited"
  }
}