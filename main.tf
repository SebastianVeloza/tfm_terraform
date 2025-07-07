terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"  # This should be 2.90.0 or later
    }
  }
}

locals{
http_listener = [
    {
      name                           = "appgw_listener"
      frontend_ip_configuration_name = "appGatewayFrontendIP"
      frontend_port_name             = "appGatewayFrontendPort"
      protocol                       = "Http"
      host_name                      = "appgw"
      require_sni                    = false
    }
  ]

  backend_address_pools = [
    {
    fqdns        = ["webapp-main.azurewebsites.net"]
    ip_addresses = []
    name         = "appgw_beap"
    }
  ]

  backend_http_settings = [
    {
      affinity_cookie_name                = ""
      cookie_based_affinity               = "Disabled"
      host_name                           = ""
      name                                = "appgw_be-htst"
      path                                = ""
      pick_host_name_from_backend_address = true
      port                                = 443
      probe_name                          = ""
      protocol                            = "Https"
      request_timeout                     = 60
      trusted_root_certificate_names      = []
      
    }
  ]

  request_routing_rules = [
    {
      name                       = "appgw_rule"
      rule_type                  = "Basic"
      http_listener_name         = "appgw_listener"
      backend_address_pool_name  = "appgw_beap"
      backend_http_settings_name = "appgw_be-htst"
      priority                   = 10
    }
  ]

  probe =[
    {
      name                = "appgw_probe"
      path                = "/path1/"
      protocol            = "Http"
      host                = "127.0.0.1"
      interval            = 60
      timeout             = 300
      unhealthy_threshold = 5
    }
  ]

  autoscale_configuration = {
    min_capacity = 1
    max_capacity = 2
  }
}

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}
provider "azurerm" {
  features {}
}

module "network" {
  source              = "./modules/network"
  resource_group_name = var.resource_group_name
  location            = var.location

  depends_on = [ azurerm_resource_group.rg ]
}

module "webapp" {
  source              = "./modules/webapp"
  resource_group_name = var.resource_group_name
  location            = var.location
  app_service_plan_id = var.app_service_plan_id # Use variable from root
  web_app_name        = "webapp-main"
  container_image     = "nginx:latest" # Replace with your container image
  container_image_url = "https://index.docker.io"

  depends_on = [ module.network ]
}

module "sql_server" {
  source = "./modules/mssql-server"
  
  name                         = "sqlsv-tfm"
 
  resource_group_name          = azurerm_resource_group.rg.name
  location                     = var.location
  administrator_login          = "adminsqltfm"
  administrator_login_password = "Pa$$admin$QL2025*"
  login_username              = "Jair Barreto"
  object_id                   = "1a204c4a-f9b1-45ca-b1ac-999148fb2487"
  tenant_id                   = "f67bff4f-df20-4acc-b5ea-0990a6334f3c"
  azuread_authentication_only = false

  tags = {
    "Despliegue" = "IaC"    
  }

}

module "empleados" {

  source = "./modules/mssql-database"
  database_name           = "empleados"
  mssql_server_id         = module.sql_server.id
  sku_name                = "Basic"

  tags = {
    "Despliegue" = "IaC"    
  }

}


module "reportes" {

  source = "./modules/mssql-database"
  database_name           = "reportes"
  mssql_server_id         = module.sql_server.id
  sku_name                = "Basic"

  tags = {
    "Despliegue" = "IaC"    
  }
  
}


module "hora_extra" {

  source = "./modules/mssql-database"
  database_name           = "hora_extra"
  mssql_server_id         = module.sql_server.id
  sku_name                = "Basic"

  tags = {
    "Despliegue" = "IaC"    
  }
  
}


module "aks" {

  source = "./modules/aks-cluster"

  cluster_name            = "aks-tfmt"
  location                = var.location
  resource_group_name     = azurerm_resource_group.rg.name
  resource_group_id       = azurerm_resource_group.rg.id
  kubernetes_version      = "1.31.7"

  private_cluster_enabled = false
  network_plugin          = "azure"
  network_policy          = "calico"
  azure_policy_enabled    = true


  default_node_pool_name                = "npsystemcnl"
  default_node_pool_vm_size             = "standard_b2ms"
  default_node_pool_node_count          = 1
  default_node_pool_max_pods            = 60
  default_node_pool_min_count           = null #1
  default_node_pool_max_count           = null #3
 
  
  tags = {
    "Despliegue" = "IaC" 
  }

  
}


module "appgw" {
  source = "./modules/application-gateway"

  application_gateway_name            = "appgw-tfm"
  resource_group_name                 = azurerm_resource_group.rg.name
  location                            = var.location
  allocation_method                   = "Static"
  pip_sku                             = "Standard"
  sku_name                            = "Standard_v2"
  sku_tier                            = "Standard_v2"
  sku_capacity                        = 2
  gateway_ip_configuration_name       = "appGatewayIpConfig"
  gateway_ip_configuration_subnet_id  = module.network.appgw_subnet_id
  frontend_port_name                  = local.http_listener[0].frontend_port_name
  frontend_port_port                  = 80
  frontend_ip_configuration_name      = "appGatewayFrontendIP"
  static_private_ip                   = "10.0.3.6"
  http_listeners                      = local.http_listener
  request_routing_rules               = local.request_routing_rules
  backend_address_pools               = local.backend_address_pools
  backend_http_settings               = local.backend_http_settings
  #probe                               = locals.probe


  tags = {
    "Despliegue" = "IaC"     
  }

}

# module "apim" {
#   source = "./modules/api-management-internal"


#   location                      = var.location
#   resource_group_name           = azurerm_resource_group.rg.name

#   apim_name                     = "apim-tfm"
#   publisher_name                = "TFM"
#   publisher_email               = "cbarretopulido@hotmail.com"
#   sku_name                      = "Developer_1"
#   domain_name_label             = "apim-tfm"


#   virtual_network_type          = "Internal"
#   public_network_access_enabled = true
#   apim_subnet_id = module.network.apim_subnet_id

# depends_on = [ module.network ]

#   tags = {
#     "Despliegue" = "IaC" 
#     "catalogy"     = "Networking"
#     "resourcetype"  = "API Management"
#     "created"       = 23232232
#     "resourceItem"  = "api-management"
    
#   }

  
# }