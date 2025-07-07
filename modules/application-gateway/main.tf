#------------------------------------------------------------
# Recursos
#------------------------------------------------------------

# Creacion de la Azure Public IP Address
data "azurerm_client_config" "current" {}

resource "azurerm_public_ip" "this" {
  name                = "pip-${var.application_gateway_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = var.allocation_method
  sku                 = var.pip_sku

  tags = var.tags
}

resource "azurerm_user_assigned_identity" "base" {
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = "mi-${var.application_gateway_name}"
  tags = var.tags
}

# Creacion del Azure Application Gateway

resource "azurerm_application_gateway" "this" {
  name                = var.application_gateway_name
  location            = var.location
  resource_group_name = var.resource_group_name
  zones               = var.zones
  tags                = var.tags
  sku {
    name     = var.sku_name
    tier     = var.sku_tier
    capacity = var.sku_capacity
  }


  identity {
    type = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.base.id]
  }

  gateway_ip_configuration {
    name      = var.gateway_ip_configuration_name
    subnet_id = var.gateway_ip_configuration_subnet_id
  }

  frontend_port {
    name = var.frontend_port_name
    port = var.frontend_port_port
  }

  frontend_ip_configuration {
    name                 = var.frontend_ip_configuration_name
    public_ip_address_id = azurerm_public_ip.this.id
  }

  frontend_ip_configuration {
    name                 = "${var.frontend_ip_configuration_name}-private"
    subnet_id = var.gateway_ip_configuration_subnet_id
    private_ip_address_allocation = "Static"
    private_ip_address = var.static_private_ip
  }

  dynamic "http_listener" {
    for_each = var.http_listeners != null ? var.http_listeners : []
    content {
      name                           = http_listener.value.name
      frontend_ip_configuration_name = http_listener.value.frontend_ip_configuration_name
      frontend_port_name             = http_listener.value.frontend_port_name
      protocol                       = http_listener.value.protocol
      host_name                      = http_listener.value.host_name
      require_sni                    = http_listener.value.require_sni
    }
  }

  dynamic "backend_address_pool" {
    for_each = var.backend_address_pools != null ? var.backend_address_pools : []
    content {
      name = backend_address_pool.value.name
      fqdns = backend_address_pool.value.fqdns
    }
  }

  dynamic "backend_http_settings" {
    for_each = var.backend_http_settings != null ? var.backend_http_settings : []
    content {
      name                  = backend_http_settings.value.name
      cookie_based_affinity = backend_http_settings.value.cookie_based_affinity
      path                  = backend_http_settings.value.path
      port                  = backend_http_settings.value.port
      protocol              = backend_http_settings.value.protocol
      request_timeout       = backend_http_settings.value.request_timeout
      pick_host_name_from_backend_address = backend_http_settings.value.pick_host_name_from_backend_address
    }
  }

  dynamic "request_routing_rule" {
    for_each = var.request_routing_rules != null ? var.request_routing_rules : []
    content {
      name                       = request_routing_rule.value.name
      rule_type                  = request_routing_rule.value.rule_type
      http_listener_name         = request_routing_rule.value.http_listener_name
      backend_address_pool_name  = request_routing_rule.value.backend_address_pool_name
      backend_http_settings_name = request_routing_rule.value.backend_http_settings_name
      priority                   = request_routing_rule.value.priority
    }
  }

  dynamic "probe" {
    for_each = var.probes != null ? var.probes : []
    content {
      name                = probe.value.name
      path                = probe.value.path
      protocol            = probe.value.protocol
      host                = probe.value.host
      interval            = probe.value.interval
      timeout             = probe.value.timeout
      unhealthy_threshold = probe.value.unhealthy_threshold
    }
  }

  dynamic "trusted_root_certificate" {
    for_each = var.trusted_root_certificate != null ? var.trusted_root_certificate : []

    content {
      name                = lookup(var.trusted_root_certificate, "name", null)
      data                = lookup(var.trusted_root_certificate, "data", null)
      key_vault_secret_id = lookup(var.trusted_root_certificate, "key_vault_secret_id", null)
    }
  }

  probe {
    name                = "probe-${var.application_gateway_name}"
    host                = var.probe_host
    interval            = var.probe_interval
    timeout             = var.probe_timeout
    unhealthy_threshold = var.probe_unhealthy_threshold
    protocol            = var.probe_protocol
    port                = var.probe_port
    path                = var.probe_path
  }

  
}

