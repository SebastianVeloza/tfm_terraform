resource "azurerm_mssql_database" "this" {
  name                           = var.database_name
  server_id                      = var.mssql_server_id
  sku_name                       = var.sku_name
  tags                           = var.tags
  create_mode                    = var.create_mode
  creation_source_database_id    = var.create_mode == "OnlineSecondary" ? var.creation_source_database_id : null
  maintenance_configuration_name = var.maintenance_configuration_name
}
