# TEMPORARY CHECKOV SECURITY TEST
# DO NOT DEPLOY
# Intentionally insecure configuration

resource "azurerm_storage_account" "checkov_security_test" {
  name                     = "checkovsecuritytest001"
  resource_group_name      = "rg-checkov-test"
  location                 = "East US"
  account_tier             = "Standard"
  account_replication_type = "LRS"

  https_traffic_only_enabled      = false
  min_tls_version                 = "TLS1_0"
  public_network_access_enabled   = true
  allow_nested_items_to_be_public = true
  shared_access_key_enabled       = true
}