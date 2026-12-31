output "cluster_id" {
  description = "The resource ID of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.id
}

output "cluster_name" {
  description = "The name of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.name
}

output "fqdn" {
  description = "The FQDN of the AKS Kubernetes API server."
  value       = azurerm_kubernetes_cluster.this.fqdn
}

output "node_resource_group" {
  description = "The auto-generated Resource Group containing the AKS cluster nodes."
  value       = azurerm_kubernetes_cluster.this.node_resource_group
}

output "oidc_issuer_url" {
  description = "The OIDC issuer URL associated with the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.oidc_issuer_url
}

output "identity_principal_id" {
  description = "The Principal ID of the AKS cluster Managed Identity."
  value       = try(azurerm_kubernetes_cluster.this.identity[0].principal_id, null)
}

output "kubelet_identity" {
  description = "The kubelet managed identity block for the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.kubelet_identity
}

output "kube_config_raw" {
  description = "Raw kubeconfig for connecting to the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.kube_config_raw
  sensitive   = true
}

output "kube_config" {
  description = "Structured kubeconfig block for configuring Kubernetes/Helm providers."
  value       = azurerm_kubernetes_cluster.this.kube_config
  sensitive   = true
}
