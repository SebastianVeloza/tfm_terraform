variable "resource_group_name" {
  description = "Name of the resource group"
  default     = "rg-tfmmicroservicios-01"
}

variable "location" {
  description = "Azure region to deploy resources"
  default     = "canadacentral"
}

variable "app_service_plan_id" {
  type        = string
  description = "The ID of the App Service Plan"
  default = "B1"
}