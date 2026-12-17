terraform {
  backend "azurerm" {
    storage_account_name = "sphumesstateaccount"
    container_name       = "portfolio-state-container"
    key                  = "portfolio.tfstate"

    use_azuread_auth = true
    use_cli           = true
  }
}