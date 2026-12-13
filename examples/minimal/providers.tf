provider "azurerm" {
  features {}

  # azurerm 5 registers no resource providers by default, so name the ones this example needs: the
  # Log Analytics workspace, its Sentinel onboarding and the connector, and Microsoft.Security, the
  # source the Defender for Cloud connector reads its alerts from.
  resource_providers_to_register = [
    "Microsoft.OperationalInsights",
    "Microsoft.Security",
    "Microsoft.SecurityInsights",
  ]

  storage_use_azuread = true
  use_oidc            = true
}
