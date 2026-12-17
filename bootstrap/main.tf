variable "location" {
  type    = string
  default = "southafricanorth"
}

resource "azurerm_resource_group" "terraform_state_rg" {
  name     = "Terraform-State-RG"
  location = var.location
}

resource "azurerm_storage_account" "state_storage_account" {
  name                            = "sphumesstateaccount"
  resource_group_name             = azurerm_resource_group.terraform_state_rg.name
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = false
}
#a comment
resource "azurerm_storage_container" "state_container" {
  name                  = "portfolio-state-container"
  storage_account_id    = azurerm_storage_account.state_storage_account.id
  container_access_type = "private"
}