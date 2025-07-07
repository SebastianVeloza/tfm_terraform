variable "database_name" {
  description = "Nombre del SQL Database a desplegar."
  default     = null
  type        = string
}

variable "mssql_server_id" {
  description = "Nombre del SQL Server donde desplegar el SQL Database"
  default     = null
  type        = string
}

variable "sku_name" {
  description = "Version de SQL Database a desplegar"
  type        = string
  default     = "Basic"
}

variable "tags" {
  description = "Tags para agregar a la base de datos."
  type        = map(string)
  default = {
    "Ambiente" = "Desa"
    "Aplicacion-Solucion" = "Integrador"
    "FechadeCreacion" = "09-02-2024"
    "NroTicketAlta" = "RITMXXXX"
    "Servicio"      =  "Infraestructura"
    
  }
}

variable "email_addresses_for_alerts" {
  description = "Lista de emails a los cuales enviar alertas de amenazas"
  default     = []
  type        = list(string)
}

variable "enable_log_monitoring" {
  description = "Habilitar el monitoreo de logs."
  default     = false
  type        = bool
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics Workspace for Audit Logs"
  default     = null
  type        = string
}

variable "enable_auditing_policy" {
  description = "Si habilitad o no extended auditing policy"
  type        = bool
  default     = false
}

variable "threat_detection_policy_enabled" {
  description = "Habilitar o no la politica de evaluacion de amenazas"
  type        = bool
  default     = true
}

variable "create_mode" {
  description = "Modo de creacion de la base de datos los tipos pueden ser Copy, Default, OnlineSecondary, PointInTimeRestore, Recovery, Restore, RestoreExternalBackup, RestoreExternalBackupSecondary, RestoreLongTermRetentionBackup y Secondary"
  type        = string
  default     = null
}

variable "creation_source_database_id" {
  description = "Base de datos origen desde donde crear la base de datos geo replica"
  type        = string
  default     = null
}

variable "enabled_logs" {
  description = "Logs a habilitar en la cuenta de almacenamiento"
  type        = list(string)
  default = [
    "Errors"
  ]
}

variable "log_retention_days" {
  description = "Dias de retencion de logs"
  type        = number
  default     = 0
}

variable "maintenance_configuration_name" {
  description = "Nombre de la configuracion de mantenimiento"
  type        = string
  default     = "SQL_Default"
}
