variable "cluster_name" {
  description = "Nombre del cluster de Kubernetes"
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Nombre del grupo de recursos donde desplegar el cluster de Kubernetes"
  default     = null
  type        = string
}

variable "resource_group_id" {
  description = "Id del grupo de recursos donde desplegar el cluster de Kubernetes"
  default     = null
  type        = string
}


variable "vnet_subnet_id" {
  description = "Id de la vnet donde desplegar el cluster de Kubernetes"
  default     = null
  type        = string
}

variable "api_subnet_id" {
  description = "Id de la vnet donde desplegar el api"
  default     = null
  type        = string
}



variable "pod_subnet_id" {
  description = "Id de la vnet donde desplegar los pods del nodepool"
  default     = null
  type        = string
}

variable "sku_tier" {
  description = "SKU Free o Paid para el despliegue de control plane"
  type        = string
  default     = "Free"
  validation {
    condition     = contains(["Free", "Paid"], var.sku_tier)
    error_message = "The image_id value must be a valid AMI id, starting with \"ami-\"."
  }
}

variable "kubernetes_version" {
  description = "Version de kubernetes"
  type        = string
  default     = null
}

variable "location" {
  description = "Nombre de la region donde desplegar el cluster de Kubernetes"
  default     = null
  type        = string
}

variable "tags" {
  description = "Tags a agregar al cluster de kubernetes"
  type        = map(string)
  default     = {
    "Ambiente" = "Desa"
    "Aplicacion-Solucion" = "Integrador"
    "FechadeCreacion" = "09-02-2024"
    "NroTicketAlta" = "RITMXXXX"
    "Servicio"      = "Infraestructura"
    
  }
}

variable "oidc_issuer_enabled" {
  description = "Cuando agregar o no un OIDC ISSUER URL"
  type        = bool
  default     = true
}

variable "workload_identity_enabled" {
  description = "Si activar o no workload identity para assignar managed identities a los service accounts"
  type        = bool
  default     = true
}

variable "default_node_pool" {
  description = "Valores de configuracion del default node pool"
  type        = any
  default     = null
}

variable "network_profile" {
  description = "Valores de configuracion para el perfil de networking del cluster de Kubernetes"
  type        = any
  default     = {}
}

variable "identity" {
  description = "Valores de configuracion para el tipo de identidad administrada del cluster de Kubernetes"
  type        = any
  default     = {}
}

variable "create_managed_identity" {
  description = "Si crear o no un managed identity"
  type        = bool
  default     = false
}

variable "ecr_sku" {
  description = "Version de SKY para el ECR"
  type        = string
  default     = "Premium"
}

variable "ecr_public_access" {
  description = "Si permitor o no acceso publico al ECR"
  type        = bool
  default     = false
}

variable "azure_policy_enabled" {
  description = "Si permitor o no acceso publico al ECR"
  type        = bool
  default     = true
}


variable "ecr_network_rule_bypass_option" {
  description = "Si permitir o no acceso de servicios de Azure al ECR"
  type        = string
  default     = "AzureServices"
}

variable "private_endpoint_subnet_id" {
  description = "Identificador de la subnet en la cual se creara un private endpoint"
  type        = string
  default     = null
}

variable "private_endpoint_subnet_name" {
  description = "Nombre de la subnet en la cual se creara un private endpoint"
  type        = string
  default     = null
}

variable "private_endpoint_vnet_name" {
  description = "Nombre de la vNet en la cual se creara un private endpoint"
  type        = string
  default     = null
}

variable "private_dns_zone_rg_name" {
  description = "Nombre del grupo de recursos donde se encuentra el Private DNS Zone en la cual se creara un registro"
  type        = string
  default     = null
}

variable "private_dns_zone_name" {
  description = "Nombre de la zona DNS"
  type        = string
  default     = null
}

variable "private_cluster_enabled" {
  description = "Si habilitar o no cluster privado de kubernetes"
  type        = bool
  default     = true
}

variable "private_dns_zone_ttl" {
  description = "TTL de la zona DNS"
  type        = number
  default     = 300
}

variable "private_dns_zone_id" {
  description = "Private DNS Zone en la cual crear el record del fqdn de la api de Kubernetes"
  type        = string
  default     = null
}

variable "worker_pools" {
  description = "Configuracion de workerpools a crear junto al cluster de kubernetes"
  type        = map(any)
  default     = {}
}

variable "aks_container_registry" {
  description = "Configuracion del container registry para asignarle permisos del managed identity del cluster de kubernetes"
  type        = string
  default     = null
}

variable "userassigned_managed_identity" {
  description = "Configuracion de la managed identity a asignar al cluster de kubernetes"
  type        = string
  default     = null
}

variable "log_analytics_workspace_id" {
  description = "Id del log analytics workspace a asociar al cluster de kubernetes"
  type        = string
  default     = null
}

variable "zones" {
  description = "Zonas de disponibilidad nodos cluster"
  type        = list(string)
  default     = ["1", "2", "3"]
}

variable "enabled_logs" {
  description = "Logs a habilitar en el cluster de kubernetes"
  type        = list(string)
  default     = [
    "kube-audit",
    "kube-audit-admin",
    "kube-apiserver",
    "kube-controller-manager",
    "cluster-autoscaler"
  ]
}

variable "log_retention_days" {
  description = "Dias de retencion de logs en el log analytics workspace"
  type        = number
  default     = 0
}

variable "acr_operation" {
  description = "Operacion acr"
  type        = string
  default     = "AcrPull"
}

variable "default_node_pool_name" {
  description = "Node pool name"
  type        = string
  default     = null
}

variable "network_plugin" {
  description = "Network_plugin"
  type        = string
  default     = "azure"
}

variable "network_policy" {
  description = "Network_policy"
  type        = string
  default     = "Calico"
}

variable "gateway_id" {
  description = "id app gateway asssociated"
  type        = string
  default     = null
}

variable "gateway_name" {
  description = "name app gateway asssociated"
  type        = string
  default     = null
}

variable "key_vault_id_disk_encription" {
  description = "ID Key Vault to save key encription"
  type        = string
  default     = null
}


variable "ad_group_id" {
  description = "id group ad admin"
  type        = string
  default     = null
}

variable "default_node_pool_vnet_subnet_id" {
  description = "Node pool vnet subnet id"
  type        = string
  default     = null
}

variable "default_node_pool_vm_size" {
  description = "Node pool vm size"
  type        = string
  default     = null
}

variable "default_node_pool_max_pods" {
  description = "Node pool vm size"
  type        = number
  default     = null
}

variable "default_node_pool_enable_auto_scaling" {
  description = "Node pool enable auto scaling"
  type        = bool
  default     = false
}

variable "default_node_pool_min_count" {
  description = "Node pool min count"
  type        = number
  default     = null
}

variable "default_node_pool_node_count" {
  description = "Node pool count"
  type        = number
  default     = null
}

variable "default_node_pool_max_count" {
  description = "Node pool max count"
  type        = number
  default     = null
}

variable "expiration_date" {
  description = "Expiration date for the key in UTC format (Y-m-d'T'H:M:S'Z')"
  type        = string
  default     = "2027-12-31T23:59:59Z"  # Puedes ajustar el valor predeterminado o dejarlo vacío si prefieres
}







