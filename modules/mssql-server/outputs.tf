output "id" {
  value = azurerm_mssql_server.this[var.name].id
}

output "server_name" {
  value = azurerm_mssql_server.this[var.name].name
}