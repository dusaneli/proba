resource "azurerm_storage_account" "st" {
  name                      = var.name
  resource_group_name       = var.resource_group_name
  location                  = var.location
  account_tier              = var.account_tier
  account_replication_type  = var.account_replication_type
  account_kind              = "StorageV2"
  shared_access_key_enabled = false

  network_rules {
    default_action             = "Deny"
    bypass                     = var.bypass
    ip_rules                   = var.ip_rules
    virtual_network_subnet_ids = var.virtual_network_subnet_ids
  }

  blob_properties {
    delete_retention_policy {
      days = var.delete_retention_days
    }
  }

  tags = var.tags
}

resource "azurerm_storage_container" "containers" {
  for_each = var.container_names

  name               = each.value
  storage_account_id = azurerm_storage_account.st.id
}

resource "azurerm_monitor_diagnostic_setting" "diags" {
  name                       = "${var.name}-diagnostic"
  target_resource_id         = azurerm_storage_account.st.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  enabled_log {
    category = "allLogs"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}

