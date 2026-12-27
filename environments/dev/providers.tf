
provider "azurerm" {
  features {}

  # Resource providers are registered separately
  # by authorized Azure administrators.
  resource_provider_registrations = "none"
}
