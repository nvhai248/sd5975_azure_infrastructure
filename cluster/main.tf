# invoking vnet and subnets modules
module "vnet_with_subnets" {
  source = "../modules/vnet-subnets"

  resource_group_name = var.cluster_name
  vnet_name           = var.cluster_name
  subnet_name         = var.cluster_name

  region = var.region

  address_space         = var.address_space
  subnet_address_prefix = var.address_space
}

module "aks_with_node_group" {
  source = "../modules/aks"

  cluster_name        = var.cluster_name
  k8s_version         = var.k8s_version
  region              = var.region
  dns_prefix          = var.cluster_name
  resource_group_name = module.vnet_with_subnets.az_rg_name
  az_subnet_id        = module.vnet_with_subnets.az_subnet_id
}
