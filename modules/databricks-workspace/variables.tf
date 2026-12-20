variable "name" {
  description = "Databricks workspace name."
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

variable "environment" {
  description = "Environment name."
  type        = string
}

variable "sku" {
  description = "Databricks workspace SKU."
  type        = string
  default     = "standard"
}

variable "tags" {
  description = "Tags applied to the resource."
  type        = map(string)
  default     = {}
}

