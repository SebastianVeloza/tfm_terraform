output "websubnet_id" {
  value = azurerm_subnet.web.id
}

output "db_subnet_id" {
  value = azurerm_subnet.db.id
}

output "network_security_group_id" {
  value = azurerm_network_security_group.web_nsg.id
}

output "appgw_subnet_id" {
  value = azurerm_subnet.appgw.id
}

output "apim_subnet_id" {
  value = azurerm_subnet.apim.id
}