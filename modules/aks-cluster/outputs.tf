output "kubelet_identity" {
  value = azurerm_kubernetes_cluster.this[var.cluster_name].kubelet_identity
}
