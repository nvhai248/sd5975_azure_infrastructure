variable "cluster_name" {
  type        = string
  description = "AKS cluster name."
}

variable "k8s_version" {
  type        = string
  description = "Kubernetes version."
  default     = "1.26"
}

variable "region" {
  type        = string
  description = "Azure region where the AKS cluster must be created. This region should match where you have created the resource group, VNet, and subnet."
}

variable "resource_group_name" {
  type        = string
  description = "Azure resource group name where the AKS cluster should be created."
}

variable "dns_prefix" {
  type        = string
  description = "DNS prefix specified when creating the managed cluster. Possible values must begin and end with a letter or number, contain only letters, numbers, and hyphens, and be between 1 and 54 characters in length. Changing this forces a new resource to be created."
  default     = "platformwale"
}

variable "az_subnet_id" {
  type        = string
  description = "Azure subnet ID where the node pools and AKS cluster need to be created."
}

variable "network_plugin" {
  type        = string
  description = "Network plugin to use for networking. Supported values are azure, kubenet, and none. Changing this forces a new resource to be created."
  default     = "azure"
}

variable "aks_tags" {
  type        = map(any)
  description = "Tags for the AKS cluster."
  default     = {}
}
