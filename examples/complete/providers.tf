provider "azurerm" {
  features {}

  # azurerm 5 registers no resource providers by default, so name the ones this example needs: the
  # Log Analytics workspace, its Sentinel onboarding and the connectors, and Microsoft.Security, the
  # source the Defender for Cloud and Defender for IoT connectors read their alerts from.
  resource_providers_to_register = [
    "Microsoft.OperationalInsights",
    "Microsoft.Security",
    "Microsoft.SecurityInsights",
  ]

  storage_use_azuread = true
  use_oidc            = true
}
