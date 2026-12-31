variable "cluster_name" {
  description = "The name of the AKS cluster."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the existing Resource Group where the AKS cluster will be created."
  type        = string
}

variable "location" {
  description = "Azure region for the AKS cluster. Defaults to the existing Resource Group's location when null."
  type        = string
  default     = null
}

variable "vnet_subnet_id" {
  description = "The resource ID of the pre-created Subnet where the default node pool will be provisioned."
  type        = string

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+/providers/Microsoft\\.Network/virtualNetworks/[^/]+/subnets/[^/]+$", var.vnet_subnet_id))
    error_message = "vnet_subnet_id must be a valid Azure Subnet resource ID."
  }
}

variable "dns_prefix" {
  description = "DNS prefix specified when creating the managed cluster. Defaults to cluster_name when null."
  type        = string
  default     = null
}

variable "kubernetes_version" {
  description = "Version of Kubernetes specified when creating the AKS managed cluster. Uses Azure's default when null."
  type        = string
  default     = null
}

variable "sku_tier" {
  description = "The SKU Tier that should be used for this Kubernetes Cluster (Free, Standard, or Premium)."
  type        = string
  default     = "Free"

  validation {
    condition     = contains(["Free", "Standard", "Premium"], var.sku_tier)
    error_message = "sku_tier must be one of: Free, Standard, Premium."
  }
}

variable "private_cluster_enabled" {
  description = "Should this Kubernetes Cluster have its API server only exposed on internal IP addresses?"
  type        = bool
  default     = false
}

variable "oidc_issuer_enabled" {
  description = "Enable or disable the OIDC issuer URL."
  type        = bool
  default     = true
}

variable "workload_identity_enabled" {
  description = "Enable or disable Azure Workload Identity (requires oidc_issuer_enabled = true)."
  type        = bool
  default     = true
}

variable "default_node_pool" {
  description = "Configuration for the default AKS node pool."
  type = object({
    name                         = optional(string, "system")
    vm_size                      = optional(string, "Standard_D2s_v3")
    node_count                   = optional(number, 1)
    auto_scaling_enabled         = optional(bool, false)
    min_count                    = optional(number, null)
    max_count                    = optional(number, null)
    os_disk_size_gb              = optional(number, 128)
    os_disk_type                 = optional(string, "Managed")
    max_pods                     = optional(number, 30)
    zones                        = optional(list(string), null)
    only_critical_addons_enabled = optional(bool, false)
    node_labels                  = optional(map(string), {})
    tags                         = optional(map(string), {})
  })
  default = {}
}

variable "additional_node_pools" {
  description = "Map of additional user node pools to create on the AKS cluster."
  type = map(object({
    vm_size              = optional(string, "Standard_D2s_v3")
    node_count           = optional(number, 1)
    auto_scaling_enabled = optional(bool, false)
    min_count            = optional(number, null)
    max_count            = optional(number, null)
    os_disk_size_gb      = optional(number, 128)
    os_disk_type         = optional(string, "Managed")
    max_pods             = optional(number, 30)
    vnet_subnet_id       = optional(string, null)
    zones                = optional(list(string), null)
    mode                 = optional(string, "User")
    node_labels          = optional(map(string), {})
    node_taints          = optional(list(string), [])
    tags                 = optional(map(string), {})
  }))
  default = {}
}

variable "network_profile" {
  description = "Network profile configuration for the AKS cluster."
  type = object({
    network_plugin      = optional(string, "azure")
    network_plugin_mode = optional(string, null)
    network_policy      = optional(string, "azure")
    load_balancer_sku   = optional(string, "standard")
    outbound_type       = optional(string, "loadBalancer")
    service_cidr        = optional(string, "10.0.0.0/16")
    dns_service_ip      = optional(string, "10.0.0.10")
    pod_cidr            = optional(string, null)
  })
  default = {}
}

variable "identity_type" {
  description = "The type of Managed Identity to assign to the AKS cluster (SystemAssigned or UserAssigned)."
  type        = string
  default     = "SystemAssigned"

  validation {
    condition     = contains(["SystemAssigned", "UserAssigned"], var.identity_type)
    error_message = "identity_type must be either SystemAssigned or UserAssigned."
  }
}

variable "identity_ids" {
  description = "List of User Assigned Managed Identity IDs. Required when identity_type is UserAssigned."
  type        = list(string)
  default     = null
}

variable "tags" {
  description = "Tags to apply to the AKS cluster."
  type        = map(string)
  default     = {}
}
