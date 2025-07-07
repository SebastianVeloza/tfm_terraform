# Modulo Azure AKS Cluster.
Este módulo permite crear un cluster de AKS en Azure.

## Variables
| Nombre | Descripción | Tipo | Default |
| ------------- | ------------- | ------------- | ------------- |
| resource_group_name | Nombre del resource group donde se creará el cluster | string | - |
| cluster_name | Nombre del cluster | string | - |
| location | Ubicación del cluster | string | - |
| kubernetes_version | Versión de Kubernetes | string | - |
| node_count | Número de nodos | number | - |
| node_vm_size | Tamaño de la VM de los nodos | string | - |
| node_disk_size_gb | Tamaño del disco de los nodos | number | - |
| node_os_disk_type | Tipo de disco del sistema operativo de los nodos | string | - |
| node_max_pods | Número máximo de pods por nodo | number | - |
| node_min_count | Número mínimo de nodos | number | - |
| node_max_count | Número máximo de nodos | number | - |
| node_type | Tipo de nodo | string | - |
| node_labels | Labels de los nodos | map | - |
| node_taints | Taints de los nodos | list | - |
| node_availability_zones | Zonas de disponibilidad de los nodos | list | - |
| node_zones_count | Número de zonas de disponibilidad de los nodos | number | - |
| node_zones_type | Tipo de zonas de disponibilidad de los nodos | string | - |
| node_zones_min_count | Número mínimo de nodos por zona de disponibilidad | number | - |
| node_zones_max_count | Número máximo de nodos por zona de disponibilidad | number | - |
| node_zones_max_pods | Número máximo de pods por zona de disponibilidad | number | - |

## Ejemplo
```bash
module "aks_cluster" {
    source = "git::
    resource_group_name = "rg-aks"
    cluster_name        = "aks-cluster"
    location            = "eastus"
    kubernetes_version  = "1.18.14"
    node_count          = 3
    node_vm_size        = "Standard_D2s_v3"
    node_disk_size_gb   = 30
    node_os_disk_type   = "Ephemeral"
    node_max_pods       = 30
    node_min_count      = 3
    node_max_count      = 3
    node_type           = "VirtualMachineScaleSets"
    node_labels         = {
      "nodepool-type" = "system"
    }
    node_taints         = [
      {
        key    = "nodepool-type"
        value  = "system"
        effect = "NoSchedule"
      }
    ]
    node_availability_zones = [
      "1",
      "2",
      "3"
    ]
    node_zones_count        = 3
    node_zones_type         = "VirtualMachineScaleSets"
    node_zones_min_count    = 3
    node_zones_max_count    = 3
    node_zones_max_pods     = 30
}
```

# Mantenimiento del modulo

Los modulos de este repositorio son mantenidos por el equipo de DevSecOps de [Pacifico Salud](https://www.pacifico.com.pe/).
