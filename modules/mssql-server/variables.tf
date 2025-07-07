#############################################
## Variables generales
#############################################

variable "name" {
  description = "Nombre del SQL Server a desplegar"
  default     = null
  type        = string
}

variable "pe_name" {
  description = "Nombre del private endpoint del recurso"
  type        = string
  default     = "pe"
}

variable "resource_group_name" {
  description = "Nombre del grupo de recursos donde desplegar el SQL Server"
  default     = null
  type        = string
}

variable "location" {
  description = "Nombre de la region donde desplegar el SQL Server"
  default     = null
  type        = string
}

variable "private_dns_zone_id" {
  description = "ID de la private dns zone"
  default     = null
  type        = string
}

variable "private_id_address" {
  description = "Direccion ip statica"
  type        = string
  default     = null
}

variable "sql_version" {
  description = "Version de Azure SQL Server Engine a desplegar"
  type        = string
  default     = "12.0"
}

variable "administrator_login" {
  description = "Usuario con permisos de escritura y lectura en el SQL Server"
  type        = string
  default     = null
}


variable "login_username" {
  description = "Nombre Grupo de seguridad de admin de SQL"
  type        = string
}

variable "object_id" {
  description = "ID del object del grupo de seguridad de ADMIN SQL"
  type        = string
}

variable "tenant_id" {
  description = "Id del tenant de Azure"
  type        = string
}


variable "administrator_login_password" {
  description = "Contrasena del usuario con permisos de escritura y lectura en el SQL Server"
  type        = string
  default     = null
}

variable azuread_authentication_only {
  description = "Solo Uso de Azure Ad Aministrator"
  type        = bool
  default     = true
}

variable "state" {
  description = "Estado de la política de alertas de seguridad"
  type        = string
  default     = "Enabled"
}

variable "storage_endpoint" {
  description = "Endpoint del Storage account"
  type        = string
  default     = null
}

variable "storage_account_access_key" {
  description = "Storage account access key"
  type        = string
  default     = null
}

variable "disabled_alerts" {
  description = "disabled alerts"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags a agregar al SQL Server"
  type        = map(string)
  default = {
    "Ambiente" = "Desa"
    "Aplicacion-Solucion" = "Integrador"
    "FechadeCreacion" = "09-02-2024"
    "NroTicketAlta" = "RITMXXXX"
    "Servicio"      =  "Infraestructura"
    
  }
}

#############################################
## Variables de deteccion de amenazas
## - threat_detection_policy
#############################################

# variable "email_acccount_admins" {
#   description = "Roles de la suscripcion a recibir email de alerta sobre amenazas"
#   default     = null
#   type        = string
# }

# variable "email_addresses" {
#   description = "Emails adicionales a recibir email de alerta sore amenazas"
#   default     = null
#   type        = list(string)
# }

variable "retention_days" {
  description = "Numero total de dias a retener la logs o eventos"
  default     = null
  type        = number
}

# variable "storage_account_access_key" {
#   description = "StorageAccount Access Key con permisos de escritura"
#   default     = null
#   type        = string
# }

# variable "storage_endpoint" {
#   description = "StorageAccount Access endpoint para subir logs de eventos"
#   default     = null
#   type        = string
# }

# variable "log_analytics_workspace_id" {
#   description = "Log Analytics Workspace for Audit Logs"
#   default     = ""
#   type        = string
# }

variable "create_keyvault_secrets" {
  description = "Si crear o no secretos de conexion en KeyVault"
  type        = bool
  default     = false
}

variable "minimum_tls_version" {
  description = "Version minima de TLS permitida"
  type        = string
  default     = "1.2"
}

variable "key_vault_id" {
  description = "KeyVault Id donde se crearan los secretos de la base de datos"
  type        = string
  default     = null
}

variable "private_endpoint_subnet_id" {
  description = "Identificador de la subnet en la cual se creara un private endpoint"
  type        = string
  default     = null
}

variable "private_endpoint_subnet_name" {
  description = "Nombre de la subnet en la cual se creara un private endpoint"
  type        = string
  default     = null
}

variable "private_endpoint_vnet_name" {
  description = "Nombre de la vNet en la cual se creara un private endpoint"
  type        = string
  default     = null
}

variable "private_dns_zone_rg_name" {
  description = "Nombre del grupo de recursos donde se encuentra el Private DNS Zone en la cual se creara un registro"
  type        = string
  default     = null
}

variable "public_network_access_enabled" {
  description = "Si configurar o no acceso publico para el Azure SQL Server"
  type        = bool
  default     = false
}

variable "private_dns_zone_virtual_network_link" {
  description = "Lista de valores asociados a virtual network links"
  type        = any
  default     = {}
}

variable "private_dns_zone_name" {
  description = "Nombre de la zona DNS"
  type        = string
  default     = "privatelink.database.windows.net"
}

variable "private_dns_zone_ttl" {
  description = "TTL de la zona DNS"
  type        = number
  default     = 300
}

variable "enable_elastic_pool" {
  description = "Activar uso de slastic pool"
  type        = bool
  default     = false
}

variable "sql_db_contributor_id" {
  type    = list(string)
  default = []
}

variable "sql_security_manager_id" {
  type    = list(string)
  default = []
}

variable "sql_server_contributor_id" {
  type    = list(string)
  default = []
}

variable "expiration_date" {
  description = "Expiration date for the key in UTC format (Y-m-d'T'H:M:S'Z')"
  type        = string
  default     = "2027-12-31T23:59:59Z"  # Puedes ajustar el valor predeterminado o dejarlo vacío si prefieres
}