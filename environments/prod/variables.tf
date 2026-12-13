variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "West Europe"
}

variable "storage_account_name" {
  description = "Globally unique storage account name."
  type        = string
  default     = "stprobaprod"
}

variable "key_vault_name" {
  description = "Key Vault name."
  type        = string
  default     = "kv-proba-prod"
}

variable "databricks_workspace_name" {
  description = "Databricks workspace name."
  type        = string
  default     = "dbw-proba-prod"
}

variable "log_analytics_name" {
  description = "Log Analytics workspace name."
  type        = string
  default     = "log-proba-prod"
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default = {
    environment = "prod"
    managed_by  = "terraform"
  }
}

