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

variable "managed_resource_group_name" {
  description = "Name of the managed resource group."
  type        = string
}

variable "public_subnet_name" {
  description = "Name of the public subnet."
  type        = string
}

variable "private_subnet_name" {
  description = "Name of the private subnet."
  type        = string
}

variable "virtual_network_id" {
  description = "ID of the virtual network."
  type        = string
}

variable "public_subnet_network_security_group_association_id" {
  description = "ID of the public subnet network security group association."
  type        = string
}

variable "private_subnet_network_security_group_association_id" {
  description = "ID of the private subnet network security group association."
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "ID of the Log Analytics workspace."
  type        = string
}

variable "tags" {
  description = "Tags applied to the resource."
  type        = map(string)
  default     = {}
}

