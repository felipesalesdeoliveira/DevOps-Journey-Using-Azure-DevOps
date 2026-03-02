locals {
  base_name                 = "${var.project_name}-${var.environment}"
  acr_name                  = substr(replace(lower("${var.project_name}${var.environment}acr"), "-", ""), 0, 50)
  key_vault_name            = substr(lower("${var.project_name}-${var.environment}-kv"), 0, 24)
  log_analytics_name        = "${local.base_name}-law"
  application_insights_name = "${local.base_name}-appi"
  aks_name                  = "${local.base_name}-aks"
}

module "resource_group" {
  source   = "../../modules/resource_group"
  name     = "rg-${local.base_name}"
  location = var.location
  tags     = var.tags
}

module "monitor" {
  source                       = "../../modules/monitor"
  resource_group_name          = module.resource_group.name
  location                     = var.location
  log_analytics_workspace_name = local.log_analytics_name
  application_insights_name    = local.application_insights_name
  tags                         = var.tags
}

module "acr" {
  source              = "../../modules/acr"
  name                = local.acr_name
  resource_group_name = module.resource_group.name
  location            = var.location
  sku                 = "Premium"
  admin_enabled       = false
  tags                = var.tags
}

module "key_vault" {
  source              = "../../modules/key_vault"
  name                = local.key_vault_name
  resource_group_name = module.resource_group.name
  location            = var.location
  tags                = var.tags
}

module "aks" {
  source                     = "../../modules/aks"
  name                       = local.aks_name
  resource_group_name        = module.resource_group.name
  location                   = var.location
  dns_prefix                 = "${var.project_name}-${var.environment}"
  kubernetes_version         = var.kubernetes_version
  node_count                 = var.node_count
  node_vm_size               = var.node_vm_size
  sku_tier                   = "Paid"
  log_analytics_workspace_id = module.monitor.log_analytics_workspace_id
  acr_id                     = module.acr.id
  tags                       = var.tags
}
