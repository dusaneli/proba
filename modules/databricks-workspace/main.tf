resource "azurerm_databricks_access_connector" "access_connector" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_databricks_workspace" "adw" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.sku
  managed_resource_group_name = "rg-dbx-test-dule-managed-${var.environment}"
  public_network_access_enabled = true
  access_connector_id = azurerm_databricks_access_connector.access_connector.id
  tags                = var.tags
}

