resource "azurerm_storage_account" "storage_account" {
  name                            = "sphumelelestorage26"
  resource_group_name             = azurerm_resource_group.porfolio_rg.name
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = true
}

resource "azurerm_storage_container" "storage_container" {
  name                  = "sphumelelestorage26-container"
  storage_account_id    = azurerm_storage_account.storage_account.id
  container_access_type = "blob"
}

