#------------------------------------------------------------
# Variables
#------------------------------------------------------------

variable "application_gateway_name" {
  description = "Nombre del Application Gateway"
  type        = string
  default     = "appgw"
}

variable "location" {
  description = "Ubicación del grupo de recursos"
  type        = string
  default     = "eastus"
}

variable "private_endpoint_subnet_id" {
  description = "ID del subnet del private endpoint"
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  type        = string
  default     = "rg"
}

variable "allocation_method" {
  description = "Metodo de asignacion de la IP publica"
  type        = string
  default     = "Dynamic"
}

variable "pip_sku" {
  description = "SKU de la IP publica"
  type        = string
  default     = "Standard"
}

variable "zones" {
  description = "Zonas de disponibilidad"
  type        = list(number)
  default     = null
}

variable "sku_name" {
  description = "SKU del Application Gateway"
  type        = string
  default     = "Standard_v2"
}

variable "sku_tier" {
  description = "Tier del SKU"
  type        = string
  default     = "Standard_v2"
}

variable "sku_capacity" {
  description = "Capacidad del SKU"
  type        = number
  default     = 2
}

variable "gateway_ip_configuration_name" {
  description = "Nombre de la configuracion de la IP del gateway"
  type        = string
  default     = "appGatewayIpConfig"
}

variable "gateway_ip_configuration_subnet_id" {
  description = "ID del subnet del gateway"
  type        = string
  default     = null
}

variable "privatelink_subnet_id" {
  description = "ID del subnet del privatelink"
  type        = string
  default     = null
}

variable "frontend_port_name" {
  description = "Nombre del puerto del frontend"
  type        = string
  default     = "appGatewayFrontendPort"
}

variable "frontend_port_port" {
  description = "Puerto del frontend"
  type        = number
  default     = 80
}

variable "frontend_ip_configuration_name" {
  description = "Nombre de la configuracion de la IP del frontend"
  type        = string
  default     = "appGatewayFrontendIP"
}

variable "http_listeners" {
  description = "Lista de HTTP listeners"
  type = list(object({
    name                           = string
    frontend_ip_configuration_name = string
    frontend_port_name             = string
    protocol                       = string
    host_name                      = string
    require_sni                    = bool
  }))
  default = null
}

variable "backend_address_pools" {
  description = "Lista de backend address pools"
  type = list(object({
    name = string
    fqdns = list(string)
  }))
  default = null
}

variable "backend_http_settings" {
  description = "Lista de backend HTTP settings"
  type = list(object({
    name                  = string
    cookie_based_affinity = string
    path                  = string
    port                  = number
    protocol              = string
    request_timeout       = number
    pick_host_name_from_backend_address = bool
  }))
  default = null
}

variable "request_routing_rules" {
  description = "Lista de request routing rules"
  type = list(object({
    name                       = string
    rule_type                  = string
    http_listener_name         = string
    backend_address_pool_name  = string
    backend_http_settings_name = string
    priority                   = number
  }))
  default = null
}

variable "probes" {
  description = "Lista de probes"
  type = list(object({
    name                = string
    path                = string
    protocol            = string
    host                = string
    interval            = number
    timeout             = number
    unhealthy_threshold = number
  }))
  default = null
}

variable "enable_autoscale" {
  description = "Habilitar autoscale"
  type        = bool
  default     = false
}

variable autoscale_configuration {
  description = "Autoscale Configuration"
  type = object({
    min_capacity = number
    max_capacity = number
  })
  default = null
}

variable "waf_configuration" {
  description = "Waf Configuration"
  type = object({
    enabled           = bool
    firewall_mode     = string
    rule_set_version  = string
  })
  default     = null
}

variable "trusted_root_certificate" {
  description = "Certificado raiz confiable"
  type = list(object({
    name                = string
    data                = string
    key_vault_secret_id = string
  }))
  default     = null
}

variable "tags" {
  description = "Tags del recurso"
  type        = map(string)
  default = {
    "Ambiente" = "Desa"
    "Aplicacion-Solucion" = "Integrador"
    "FechadeCreacion" = "09-02-2024"
    "NroTicketAlta" = "RITMXXXX"
    "Servicio"      =  "Infraestructura"
    
  }
}

variable "log_analytics_workspace_id" {
  description = "ID del workspace de Log Analytics"
  type        = string
  default     = null
}

variable "enabled_logs" {
  description = "Logs a habilitar"
  type        = list(string)
  default = [
    "ApplicationGatewayAccessLog"
  ]
}

variable "log_retention_days" {
  description = "Dias de retencion de logs"
  type        = number
  default     = 0
}

variable "enabled_metrics" {
  description = "Metricas habilitadas"
  type        = list(string)
  default     = null
}

variable "metric_retention_days" {
  description = "Dias de retencion de metricas"
  type        = number
  default     = 30
}

#Probe health
variable "probe_host" {
  description = "Probe health host"
  type        = string
  default     = "127.0.0.1"
}

variable "probe_interval" {
  description = "Probe health interval"
  type        = number
  default     = 30
}

variable "probe_timeout" {
  description = "Probe health timeout"
  type        = number
  default     = 30
}

variable "probe_unhealthy_threshold" {
  description = "Probe health unhealthy threshold"
  type        = number
  default     = 3
}

variable "probe_protocol" {
  description = "Probe health protocol"
  type        = string
  default     = "Http"
}

variable "probe_port" {
  description = "Probe health port"
  type        = number
  default     = 80
}

variable "probe_path" {
  description = "Probe health path"
  type        = string
  default     = "/app1/status.html"
}

variable "metric_alert_severity" {
  description = "Severidad de la alerta"
  type        = number
  default     = null
}

variable "metric_alert_enabled" {
  description = "Habilitar la métrica de la alerta"
  type        = bool
  default     = true
}

variable "metric_alert_metric_name" {
  description = "Nombre de la métrica"
  type        = string
  default     = null
}

variable "metric_alert_aggregation" {
  description = ""
  type        = string
  default     = null
}

variable "metric_alert_operator" {
  description = ""
  type        = string
  default     = null
}

variable "metric_alert_threshold" {
  description = ""
  type        = number
  default     = null
}

variable "key_vault_id" {
  description = "Id del Key Vault"
  type        = string
  default     = null
}

variable "key_vault_secret_id" {
  description = "Id del secret del Key Vault"
  type        = string
  default     = null
}


variable "static_private_ip" {
  description = "IP estatica del app gw"
  type        = string
  default     = null
}