data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "storage" {
  name = "rg-dbx-test-dule-storage-test"
}

data "azurerm_resource_group" "key_vault" {
  name = "rg-dbx-test-dule-kv-test"
}

data "azurerm_resource_group" "databricks" {
  name = "rg-dbx-test-dule-dbw-test"
}

data "azurerm_resource_group" "log_analytics" {
  name = "rg-dbx-test-dule-log-test"
}

data "azurerm_resource_group" "vnet" {
  name = "rg-dbx-test-dule-vnet-test"
}

module "storage_account" {
  source = "../../modules/storage-account"

  name                = "stdbxtestdule${var.environment}"
  resource_group_name = data.azurerm_resource_group.storage.name
  location            = data.azurerm_resource_group.storage.location
  ip_rules            = var.ip_rules
  virtual_network_subnet_ids = var.virtual_network_subnet_ids
  bypass              = var.bypass
  account_replication_type = var.account_replication_type
  log_analytics_workspace_id = module.log_analytics.workspace_id
  delete_retention_days = var.delete_retention_days
  tags                = var.tags
}

module "key_vault" {
  source = "../../modules/key-vault"

  name                = "kv-dbx-test-dule-${var.environment}"
  resource_group_name = data.azurerm_resource_group.key_vault.name
  location            = data.azurerm_resource_group.key_vault.location
  tenant_id           = data.azurerm_client_config.current.tenant_id
  object_id          = data.azurerm_client_config.current.object_id
  log_analytics_workspace_id = module.log_analytics.workspace_id
  tags                = var.tags
}
#
# module "databricks_workspace" {
#   source = "../../modules/databricks-workspace"
#
#   name                = var.databricks_workspace_name
#   resource_group_name = data.azurerm_resource_group.databricks.name
#   location            = data.azurerm_resource_group.databricks.location
#   tags                = var.tags
# }
#
module "log_analytics" {
  source = "../../modules/log-analytics"

  name                = "log-dbx-test-dule-${var.environment}"
  resource_group_name = data.azurerm_resource_group.log_analytics.name
  location            = data.azurerm_resource_group.log_analytics.location
  tags                = var.tags
}

