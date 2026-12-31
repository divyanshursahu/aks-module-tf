# aks-module-tf

Reusable Terraform module for provisioning an Azure Kubernetes Service (AKS) cluster into an **existing Resource Group** and **pre-created Subnet**, targeting `hashicorp/azurerm` `5.16.0`.

## Prerequisites

- An existing Azure Resource Group (passed via `resource_group_name`).
- A pre-created Virtual Network Subnet (passed via `vnet_subnet_id`).
- Root module `provider "azurerm"` block configured (note: in `azurerm` 5.x, `resource_provider_registrations` defaults to `"none"`, so ensure required resource providers such as `Microsoft.ContainerService` are registered or set `resource_provider_registrations = "core"`).

## Usage

```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "core"
}

module "aks" {
  source = "git::https://github.com/<your-org>/aks-module-tf.git" # or local path "./"

  cluster_name        = "my-aks-cluster"
  resource_group_name = "my-existing-rg"
  vnet_subnet_id      = "/subscriptions/<sub-id>/resourceGroups/<rg>/providers/Microsoft.Network/virtualNetworks/<vnet>/subnets/<subnet>"

  default_node_pool = {
    name                 = "system"
    vm_size              = "Standard_D2s_v3"
    auto_scaling_enabled = true
    min_count            = 1
    max_count            = 3
  }

  tags = {
    Environment = "dev"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `cluster_name` | Name of the AKS cluster | `string` | n/a | yes |
| `resource_group_name` | Name of the existing Resource Group | `string` | n/a | yes |
| `vnet_subnet_id` | Resource ID of the pre-created Subnet | `string` | n/a | yes |
| `location` | Azure region (defaults to the Resource Group's location) | `string` | `null` | no |
| `dns_prefix` | DNS prefix (defaults to `cluster_name`) | `string` | `null` | no |
| `kubernetes_version` | Kubernetes version | `string` | `null` | no |
| `sku_tier` | AKS SKU tier (`Free`, `Standard`, `Premium`) | `string` | `"Free"` | no |
| `private_cluster_enabled` | Enable private API server | `bool` | `false` | no |
| `oidc_issuer_enabled` | Enable OIDC issuer | `bool` | `true` | no |
| `workload_identity_enabled` | Enable Azure Workload Identity | `bool` | `true` | no |
| `default_node_pool` | Default node pool settings | `object(...)` | `{}` | no |
| `additional_node_pools` | Map of additional user node pools | `map(object(...))` | `{}` | no |
| `network_profile` | AKS network profile settings | `object(...)` | `{}` | no |
| `identity_type` | `SystemAssigned` or `UserAssigned` | `string` | `"SystemAssigned"` | no |
| `identity_ids` | User Assigned Identity IDs | `list(string)` | `null` | no |
| `tags` | Resource tags | `map(string)` | `{}` | no |

## Outputs

- `cluster_id`
- `cluster_name`
- `fqdn`
- `node_resource_group`
- `oidc_issuer_url`
- `identity_principal_id`
- `kubelet_identity`
- `kube_config_raw` (sensitive)
- `kube_config` (sensitive)
