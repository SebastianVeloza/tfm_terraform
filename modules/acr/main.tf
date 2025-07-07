#-------------------------------------------------------
# Azure Container Registry Configuration
#-------------------------------------------------------


resource "azurerm_user_assigned_identity" "registry_identity" {
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = "mi-${var.registry_name}"
  tags                = var.tags

}

resource "azurerm_container_registry" "this" {
  for_each                      = toset([var.registry_name])
  name                          = var.registry_name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  sku                           = var.sku_tier
  public_network_access_enabled = var.public_network_access_enabled
  network_rule_bypass_option    = var.network_rule_bypass_option
  admin_enabled                 = var.admin_enabled


  tags                          = var.tags

  identity {
    type = "UserAssigned"
    identity_ids = [
      azurerm_user_assigned_identity.registry_identity.id
    ]
  }    
    

}


