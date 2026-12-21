data "azurerm_client_config" "current" {}

# Data sources - Resource Groups

data "azurerm_resource_group" "storage" {
  name = "rg-dbx-test-dule-storage-prod"
}

data "azurerm_resource_group" "key_vault" {
  name = "rg-dbx-test-dule-kv-prod"
}

data "azurerm_resource_group" "databricks" {
  name = "rg-dbx-test-dule-dbw-prod"
}

data "azurerm_resource_group" "log_analytics" {
  name = "rg-dbx-test-dule-log-prod"
}

data "azurerm_resource_group" "vnet" {
  name = "rg-dbx-test-dule-vnet-prod"
}

# Data sources - VNet and Subnets

data "azurerm_virtual_network" "vnet" {
  name                = "vnet-dbx-test-dule-dev"
  resource_group_name = data.azurerm_resource_group.vnet.name
}

data "azurerm_subnet" "snet_public" {
  name                 = "snet-dbx-public"
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  resource_group_name  = data.azurerm_resource_group.vnet.name
}

data "azurerm_subnet" "snet_private" {
  name                 = "snet-dbx-private"
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  resource_group_name  = data.azurerm_resource_group.vnet.name
}

# Locals variables

locals {
  storage_allowed_subnet_ids = distinct(concat(
    [
      data.azurerm_subnet.snet_public.id,
      data.azurerm_subnet.snet_private.id,
    ],
    var.additional_virtual_network_subnet_ids,
  ))
}

# Modules

module "storage_account" {
  source = "../../modules/storage-account"

  name                       = "stdbxtestdule${var.environment}"
  resource_group_name        = data.azurerm_resource_group.storage.name
  location                   = data.azurerm_resource_group.storage.location
  container_names            = var.storage_container_names
  ip_rules                   = var.ip_rules
  virtual_network_subnet_ids = local.storage_allowed_subnet_ids
  bypass                     = var.bypass
  account_replication_type   = var.account_replication_type
  log_analytics_workspace_id = module.log_analytics.workspace_id
  delete_retention_days      = var.delete_retention_days
  tags                       = var.tags
}

module "key_vault" {
  source = "../../modules/key-vault"

  name                       = "kv-dbx-test-dule-${var.environment}"
  resource_group_name        = data.azurerm_resource_group.key_vault.name
  location                   = data.azurerm_resource_group.key_vault.location
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  object_id                  = data.azurerm_client_config.current.object_id
  ip_rules                   = var.ip_rules
  virtual_network_subnet_ids = local.storage_allowed_subnet_ids
  bypass                     = var.bypass
  log_analytics_workspace_id = module.log_analytics.workspace_id
  tags                       = var.tags
}

module "databricks_workspace" {
  source = "../../modules/databricks-workspace"

  name                                                 = "dbw-dbx-test-dule-${var.environment}"
  resource_group_name                                  = data.azurerm_resource_group.databricks.name
  location                                             = data.azurerm_resource_group.databricks.location
  managed_resource_group_name                          = "rg-dbx-test-dule-managed-${var.environment}"
  log_analytics_workspace_id                           = module.log_analytics.workspace_id
  public_subnet_name                                   = data.azurerm_subnet.snet_public.name
  private_subnet_name                                  = data.azurerm_subnet.snet_private.name
  virtual_network_id                                   = data.azurerm_virtual_network.vnet.id
  public_subnet_network_security_group_association_id  = data.azurerm_subnet.snet_public.network_security_group_association_id
  private_subnet_network_security_group_association_id = data.azurerm_subnet.snet_private.network_security_group_association_id
  tags                                                 = var.tags
}

module "log_analytics" {
  source = "../../modules/log-analytics"

  name                = "log-dbx-test-dule-${var.environment}"
  resource_group_name = data.azurerm_resource_group.log_analytics.name
  location            = data.azurerm_resource_group.log_analytics.location
  tags                = var.tags
}

