variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "bypass" {
  description = "Specifies which traffic can bypass the network rules."
  type        = list(string)
}

variable "ip_rules" {
  description = "List of IP rules to allow access to the storage account."
  type        = list(string)
}

variable "virtual_network_subnet_ids" {
  description = "List of virtual network subnet IDs to allow access to the storage account."
  type        = list(string)
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
}

variable "account_replication_type" {
  description = "The type of replication to use for the storage account."
  type        = string
}

variable "delete_retention_days" {
  description = "The number of days that the soft delete retention policy is enabled for."
  type        = number
}

