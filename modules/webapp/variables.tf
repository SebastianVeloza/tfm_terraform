variable "resource_group_name" {
  type = string
  description = "The name of the resource group"
}

variable "location" {
  type = string
  description = "The Azure region to deploy resources"
}

variable "web_app_name" {
  type = string
  description = "The name of the Web App"
}

variable "container_image" {
  type        = string
  description = "The Docker image to use for the web app"
  default     = "nginx:latest"
}

variable "container_image_url" {
  type        = string
  description = "The Docker image to use for the web app"
  default     = "https://index.docker.io"
}

variable "app_service_plan_id" {
  type = string
  description = "The ID of the App Service Plan"
}