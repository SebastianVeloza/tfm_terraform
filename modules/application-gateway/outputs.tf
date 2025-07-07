#------------------------------
# Salidas
#------------------------------

output "application_gateway_id" {
  description = "Id del Application Gateway"
  value       = azurerm_application_gateway.this.id
}

output "application_gateway_name" {
  description = "Nombre del Application Gateway"
  value       = azurerm_application_gateway.this.name
}

output "application_gateway_frontend_ip_configuration_id" {
  description = "Id del frontend IP configuration del Application Gateway"
  value       = azurerm_application_gateway.this.frontend_ip_configuration[0].id
}

