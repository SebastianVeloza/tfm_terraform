variable "resource_group_name" {
  description = "The name of the resource group in which to create the Firewall"
  type        = string
  default     = null
}

variable "location" {
  description = "The location/region in which to create the Firewall"
  type        = string
  default     = null
}

variable "apim_name" {
  description = "Nombre del api manager"
  type        = string
  default     = null
}

variable "publisher_name" {
  description = "Nombre del publicador api manager"
  type        = string
  default     = null
}

variable "sku_name" {
  description = "Sku"
  type        = string
  default     = null
}

variable "virtual_network_type" {
  description = "Tipo de red virtual"
  type        = string
  default     = "Internal"
}

variable "apim_subnet_id" {
  description = "Tipo de red virtual"
  type        = string
  default     = null
}

variable "private_dns_zone_id" {
  description = "ID de la private dns zone"
  default     = null
  type        = string
}

variable "pep_subnet_id" {
  description = "Tipo de red virtual"
  type        = string
  default     = null
}

variable "publisher_email" {
  description = "email del publicador apim"
  type        = string
  default     = null
}

variable "identity" {
  description = "Identity del api management."
  type = object({
    type            = string # SystemAssigned, UserAssigned, both ( SystemAssigned, UserAssigned )
    identity_ids    = list(string)
  })
  default = null
}

variable "public_network_access_enabled" {
  description = "flag de acceso publico"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags del api management."
  type    = object({
    catalogy      = string
    resourcetype  = string
    created       = number
    resourceItem  = string
  })
  default = null
}

variable "tags2" {
  description = "Tags para agregar a la base de datos."
  type        = map(string)
  default = {
    "Ambiente" = "Desa"
    "Aplicacion-Solucion" = "Integrador"
    "FechadeCreacion" = "17/10/2024"
    "NroTicketAlta" = "RITMXXXX"
    "Servicio"      =  "Infraestructura"
    "Despliegue" = "IaC" 
    
  }
}

variable "allocation_method" {
  description = "Metodo de asignacion de la IP publica"
  type        = string
  default     = "Static"
}

variable "pip_sku" {
  description = "SKU de la IP publica"
  type        = string
  default     = "Standard"
}

variable "domain_name_label" {
  description = "DNS name label"
  type        = string
  default     = "api-management-dev"
}

# diagnostic settings para api management
variable "log_analytics_workspace_id" {
  description = "ID del Log Analytics Workspace"
  type        = string
  default     = null
}

variable "enabled_logs" {
  description = "Logs a habilitar"
  type        = list(string)
  default = [
    "GatewayLogs",
    "WebSocketConnectionLogs"
  ]
}

# variable "log_retention_days" {
#   description = "Dias de retencion de logs en el log analytics workspace"
#   type        = number
#   default     = 0
# }

variable "api_policy" {
  description = "Policy content for the API"
  type        = string
  default     = ""
}

variable "azurerm_api_management_api_name" {
  description = "Nombre del api-manager"
  type        = string
  default     = "apim-api-pss"
}

variable "azurerm_api_management_api_revision" {
  description = "Nombre del api-manager"
  type        = number
  default     = 1
}

variable "display_name" {
  description = "Display name"
  type        = string
  default     = null
}

variable "path" {
  description = "path"
  type        = string
  default     = null
}

variable "protocols" {
  description = "Protocolos habilitar"
  type        = list(string)
  default = [
    "http"
  ]
}

variable "key_vault_id" {
  description = "Id del KV donde estan los certificados"
  default     = null
  type        = string
}
