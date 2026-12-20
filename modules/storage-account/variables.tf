variable "name" {
  description = "Globally unique storage account name."
  type        = string
}

variable "container_names" {
  description = "Names of blob containers to create in the storage account."
  type        = set(string)
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "account_tier" {
  description = "Storage account tier."
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Storage account replication type."
  type        = string
  default     = "LRS"
}

variable "virtual_network_subnet_ids" {
  description = "List of virtual network subnet IDs to allow access to the storage account."
  type        = list(string)
  default     = []
}

variable "bypass" {
  description = "Specifies which traffic can bypass the network rules."
  type        = list(string)
  default     = []
}

variable "ip_rules" {
  description = "List of IP rules to allow access to the storage account."
  type        = list(string)
  default     = []
}

variable "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics Workspace to send diagnostic logs to."
  type        = string
}

variable "delete_retention_days" {
  description = "The number of days that the soft delete retention policy is enabled for."
  type        = number
}

variable "tags" {
  description = "Tags applied to the resource."
  type        = map(string)
  default     = {}
}

