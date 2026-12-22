resource "azurerm_databricks_access_connector" "access_connector" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_databricks_workspace" "adw" {
  name                                  = var.name
  resource_group_name                   = var.resource_group_name
  location                              = var.location
  sku                                   = "premium"
  managed_resource_group_name           = var.managed_resource_group_name
  public_network_access_enabled         = true
  network_security_group_rules_required = "AllRules" # Required when public_network_access_enabled is set to false
  access_connector_id                   = azurerm_databricks_access_connector.access_connector.id
  default_storage_firewall_enabled      = true

  custom_parameters {
    no_public_ip        = true
    public_subnet_name  = var.public_subnet_name
    private_subnet_name = var.private_subnet_name
    virtual_network_id  = var.virtual_network_id

    public_subnet_network_security_group_association_id  = var.public_subnet_network_security_group_association_id
    private_subnet_network_security_group_association_id = var.private_subnet_network_security_group_association_id
  }

  tags = var.tags
}

resource "azurerm_monitor_diagnostic_setting" "diags" {
  name                       = "${var.name}-diagnostic"
  target_resource_id         = azurerm_databricks_workspace.adw.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  enabled_log {
    category = "allLogs"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}

