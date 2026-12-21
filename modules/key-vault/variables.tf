variable "name" {
  description = "Key Vault name."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "tenant_id" {
  description = "Azure tenant ID."
  type        = string
}

variable "sku_name" {
  description = "Key Vault SKU."
  type        = string
  default     = "standard"
}

variable "object_id" {
  description = "Object ID of the service principal."
  type        = string
}

variable "tags" {
  description = "Tags applied to the resource."
  type        = map(string)
  default     = {}
}

variable "log_analytics_workspace_id" {
  description = "Log Analytics Workspace ID for diagnostic settings."
  type        = string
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