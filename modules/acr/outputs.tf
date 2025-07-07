output "id" {
  value = azurerm_container_registry.this[var.registry_name].id
}

output "name" {
  value = var.registry_name
}

