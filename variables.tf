variable "region" {
  type        = string
  description = "AKS region where the resources are being created"
}

variable "cluster_name" {
  type        = string
  description = "AKS cluster name; the same name is used for resource group, VNet, and subnets"
  default     = "devop-aks"
}

variable "k8s_version" {
  type        = string
  description = "Kubernetes version"
  default     = "1.33.3"
}
