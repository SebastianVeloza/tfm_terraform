resource "azurerm_service_plan" "app_service_plan" {
  name                = "webapp-fronttfm"
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "web_app" {
  name                = var.web_app_name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.app_service_plan.id

  site_config {
    always_on = true
    container_registry_use_managed_identity = false
    
    application_stack {
      docker_image_name = var.container_image
      docker_registry_url = var.container_image_url
    }
  }

  app_settings = {
    WEBSITES_ENABLE_APP_SERVICE_STORAGE = "false"
  }
}