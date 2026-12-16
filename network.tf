resource "azurerm_service_plan" "service_plan" {
  name                = "Service-Plan"
  location            = var.location
  resource_group_name = azurerm_resource_group.porfolio_rg.name
  os_type             = "Linux"
  sku_name            = "F1"
}

resource "azurerm_linux_web_app" "portfolio_web_app" {
  name                = "sphumelele-cloud-portfolio"
  resource_group_name = azurerm_resource_group.porfolio_rg.name
  location            = var.location
  service_plan_id     = azurerm_service_plan.service_plan.id
  https_only          = true


  site_config {
    always_on     = false
    ftps_state    = "Disabled"
    http2_enabled = true
  }
}

