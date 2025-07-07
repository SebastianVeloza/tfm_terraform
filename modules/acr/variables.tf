variable "registry_name" {
  description = "El nombre del Registro de Contenedores de Azure."
  type        = string
  default     = null
}

variable "pe_registry_name"{
  description = "Nombre del private endpoint del recurso"
  type        = string
  default     = "pe"
}

variable "resource_group_name" {
  description = "El nombre del grupo de recursos donde se creará el Registro de Contenedores de Azure y el Punto de Enlace Privado."
  type        = string
  default     = null
}

variable "location" {
  description = "La región de Azure donde se ubicarán el Registro de Contenedores de Azure y el Punto de Enlace Privado."
  type        = string
  default     = null
}

variable "sku_tier" {
  description = "El nivel de SKU para el Registro de Contenedores de Azure."
  type        = string
  default     = null
}

variable "private_dns_zone_id" {
  description = "ID de la private dns zone"
  default     = null
  type        = string
}

variable "public_network_access_enabled" {
  description = "Especifica si el acceso de red público al Registro de Contenedores de Azure está habilitado."
  type        = bool
  default     = false
}

variable "admin_enabled" {
  description = "Especifica si el administrador está habilitado."
  type        = bool
  default     = false
}

variable "network_rule_bypass_option" {
  description = "Las opciones de omisión para las reglas de red del Registro de Contenedores de Azure."
  type        = string
  default     = null
}

variable "private_endpoint_subnet_id" {
  description = "La ID de la subred donde se creará el Punto de Enlace Privado para el Registro de Contenedores de Azure. Establecer como null si no deseas crear un Punto de Enlace Privado."
  type        = string
  default     = null
}

variable "private_endpoint_vnet_name" {
  description = "El nombre de la Red Virtual donde se creará el Punto de Enlace Privado para el Registro de Contenedores de Azure."
  type        = string
  default     = null
}

variable "private_dns_zone_rg_name" {
  description = "El nombre del grupo de recursos donde se creará la zona DNS privada para el Registro de Contenedores de Azure."
  type        = string
  default     = null
}

variable "private_dns_zone_name" {
  description = "El nombre del grupo de recursos donde se creará la zona DNS privada para el Registro de Contenedores de Azure."
  type        = string
  default     = "privatelink.azurecr.io"
}

variable "private_dns_zone_ttl" {
  description = "TTL de la zona DNS"
  type        = number
  default     = 300
}

# diagnostic settings para acr
variable "log_analytics_workspace_id" {
  description = "ID del Log Analytics Workspace"
  type        = string
  default     = null
}

variable "enabled_logs" {
  description = "Logs a habilitar"
  type        = list(string)
  default = [
    "ContainerRegistryLoginEvents",
    "ContainerRegistryRepositoryEvents"
  ]
}

variable "log_retention_days" {
  description = "Dias de retencion de logs en el log analytics workspace"
  type        = number
  default     = 0
}




variable "tags" {
  description = "Tags para agregar a la base de datos."
  type        = map(string)
  default = {
    "Ambiente" = "Desa"    
  }
}

variable "expiration_date" {
  description = "Expiration date for the key in UTC format (Y-m-d'T'H:M:S'Z')"
  type        = string
  default     = "2027-12-31T23:59:59Z"  # Puedes ajustar el valor predeterminado o dejarlo vacío si prefieres
}
