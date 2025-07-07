resource "azurerm_public_ip" "this" {
    for_each            = toset([var.apim_name])
    name                = "pip-${var.apim_name}"
    location            = var.location
    resource_group_name = var.resource_group_name
    allocation_method   = var.allocation_method
    sku                 = var.pip_sku
    domain_name_label   = var.domain_name_label
    tags                = var.tags2
}

resource "azurerm_user_assigned_identity" "apim_identity" {
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = "mi-${var.apim_name}"
  tags                = var.tags2

}


resource "azurerm_api_management" "this" {
    for_each                            = toset([var.apim_name])
    location                            = var.location
    resource_group_name                 = var.resource_group_name
    name                                = var.apim_name
    publisher_name                      = var.publisher_name
    publisher_email                     = var.publisher_email
    sku_name                            = var.sku_name
    virtual_network_type                = var.virtual_network_type
    public_network_access_enabled       = var.public_network_access_enabled
    tags                = var.tags2
    
    identity {
    type = "UserAssigned"
    identity_ids = [
      azurerm_user_assigned_identity.apim_identity.id
    ]
  }

    protocols {
        enable_http2 = false
    }

    sign_up {
        enabled = false
        terms_of_service {
            consent_required = false
            enabled          = false
        }
    }

    virtual_network_configuration {
        subnet_id = var.apim_subnet_id
    }

    lifecycle {
        ignore_changes = [hostname_configuration]
    }
    public_ip_address_id = azurerm_public_ip.this[each.key].id

    depends_on  = [
      azurerm_public_ip.this
    ]
}

resource "azurerm_api_management_custom_domain" "this" {
  for_each =  toset([var.apim_name])
  api_management_id = azurerm_api_management.this[var.apim_name].id
  gateway {
    host_name    = "${var.apim_name}.azure-api.net"
    negotiate_client_certificate = true
    default_ssl_binding = true
  }
}

resource "azurerm_api_management_api" "this" {
    for_each            = toset([var.apim_name])
    resource_group_name = var.resource_group_name
    name                = var.azurerm_api_management_api_name
    api_management_name = azurerm_api_management.this[var.apim_name].name
    revision            = var.azurerm_api_management_api_revision
    display_name        = var.display_name
    path                = var.path
    protocols           = var.protocols
}

resource "azurerm_api_management_api_policy" "this" {
    for_each            = toset([var.apim_name])
    api_name            = azurerm_api_management_api.this[var.apim_name].name
    api_management_name = azurerm_api_management_api.this[var.apim_name].api_management_name
    resource_group_name = var.resource_group_name
    xml_content         = var.api_policy
}


# ### apis



#   resource "azurerm_api_management_api" "this" {
#     resource_group_name = var.resource_group_name
#     name                = var.azurerm_api_management_api_name
#     api_management_name = azurerm_api_management.this.name
#     revision            = var.azurerm_api_management_api_revision
#     display_name        = var.display_name
#     path                = var.path
#     protocols           = var.protocols

#     import {
#     content_format = "swagger-link-json"
#     content_value  = "/apis/api1.json"
#   }

# }