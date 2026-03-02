output "id" {
  value       = azurerm_kubernetes_cluster.this.id
  description = "AKS ID"
}

output "name" {
  value       = azurerm_kubernetes_cluster.this.name
  description = "AKS name"
}

output "kube_config_raw" {
  value       = azurerm_kubernetes_cluster.this.kube_config_raw
  description = "Raw kubeconfig"
  sensitive   = true
}
