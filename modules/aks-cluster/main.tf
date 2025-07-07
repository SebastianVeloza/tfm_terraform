#------------------------------------------------
# Azure Kubernetes Service
#------------------------------------------------

resource "azurerm_user_assigned_identity" "aks_identity" {
  resource_group_name = var.resource_group_name
  location            = var.location
  name = "mi-${var.cluster_name}"
  tags = var.tags
}

resource "azurerm_role_assignment" "this" {
  scope                 = var.resource_group_id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_user_assigned_identity.aks_identity.principal_id
}

#------------------------------------------------
# Asignacion de rol sobre Azure Container Registry para kubelet identity.
#------------------------------------------------

#####################################################  CLUSTER ###########################################

resource "azurerm_kubernetes_cluster" "this" {
  for_each            = toset([var.cluster_name])
  name                = var.cluster_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_tier            = var.sku_tier
  kubernetes_version  = var.kubernetes_version
  dns_prefix          = "${var.cluster_name}-dns"
  oidc_issuer_enabled = var.oidc_issuer_enabled
  node_resource_group = "rg-nodes-${var.cluster_name}"
  azure_policy_enabled                = var.azure_policy_enabled
  private_cluster_enabled = var.private_cluster_enabled
  local_account_disabled = false
  workload_identity_enabled        = var.workload_identity_enabled
  


  network_profile {
    network_plugin = var.network_plugin
    network_policy = var.network_policy
    
  }

  default_node_pool {
    name                = var.default_node_pool_name
    vm_size             = var.default_node_pool_vm_size
    node_count          = var.default_node_pool_node_count
    max_pods            = var.default_node_pool_max_pods
    min_count           = var.default_node_pool_min_count
    max_count           = var.default_node_pool_max_count
    vnet_subnet_id      = var.vnet_subnet_id
    tags                = var.tags
    pod_subnet_id       = var.pod_subnet_id
    
  }

  key_vault_secrets_provider {
    secret_rotation_enabled = true
  }
  
  storage_profile {
    blob_driver_enabled = true
    disk_driver_enabled = true
    file_driver_enabled = true 
    snapshot_controller_enabled = true
  }


  identity {
    type = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.aks_identity.id]
  }

  tags = var.tags


}