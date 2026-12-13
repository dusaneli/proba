output "resource_group_name" {
  value = data.azurerm_resource_group.storage.name
}

output "storage_account_id" {
  value = module.storage_account.id
}

# output "key_vault_uri" {
#   value = module.key_vault.vault_uri
# }
#
# output "databricks_workspace_url" {
#   value = module.databricks_workspace.workspace_url
# }
#
# output "log_analytics_id" {
#   value = module.log_analytics.id
# }

