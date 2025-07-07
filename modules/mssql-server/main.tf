resource "azurerm_mssql_server" "this" {
  for_each                      = toset([var.name])
  name                          = var.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  version                       = var.sql_version
  administrator_login           = var.administrator_login
  administrator_login_password  = var.administrator_login_password
  minimum_tls_version           = var.minimum_tls_version
  public_network_access_enabled = var.public_network_access_enabled
  tags                          = var.tags


  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.sqls_identity.id]
  }

  azuread_administrator {
    azuread_authentication_only = var.azuread_authentication_only
    login_username              = var.login_username
    object_id                   = var.object_id
    tenant_id                   = var.tenant_id
    }


  primary_user_assigned_identity_id            = azurerm_user_assigned_identity.sqls_identity.id

  depends_on = [ azurerm_user_assigned_identity.sqls_identity ]
}


resource "azurerm_user_assigned_identity" "sqls_identity" {
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = "mi-${var.name}"
  tags                = var.tags

}

#Asignación de permisos
resource "azurerm_role_assignment" "sql_db_contributor" {
  for_each = toset(var.sql_db_contributor_id)
  scope                 = azurerm_mssql_server.this[var.name].id
  role_definition_name  = "SQL DB Contributor"
  principal_id          = each.value
}


resource "azurerm_role_assignment" "sql_security_manager" {
  for_each = toset(var.sql_security_manager_id)
  scope                 = azurerm_mssql_server.this[var.name].id
  role_definition_name  = "SQL Security Manager"
  principal_id          = each.value
}

resource "azurerm_role_assignment" "sql_server_contributor" {
  for_each = toset(var.sql_server_contributor_id)
  scope                 = azurerm_mssql_server.this[var.name].id
  role_definition_name  = "SQL Server Contributor"
  principal_id          = each.value
}


resource "azurerm_mssql_server_extended_auditing_policy" "this" {
  for_each             = toset([var.name])
  server_id                    = azurerm_mssql_server.this[var.name].id
  log_monitoring_enabled =  true
  retention_in_days            = 30  # Opcional: duración de retención de registros en Log Analytics
}


