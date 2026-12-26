
variable "resource_group_name" {
  description = "Existing Azure resource group name"
  type        = string
}

variable "location" {
  description = "Azure deployment region"
  type        = string
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
}

variable "vnet_address_space" {
  description = "Virtual network address ranges"
  type        = list(string)
}

variable "postgresql_subnet_name" {
  description = "PostgreSQL delegated subnet name"
  type        = string
}

variable "postgresql_subnet_prefixes" {
  description = "PostgreSQL subnet address ranges"
  type        = list(string)
}

variable "management_subnet_name" {
  description = "Management subnet name"
  type        = string
}

variable "management_subnet_prefixes" {
  description = "Management subnet address ranges"
  type        = list(string)
}

variable "tags" {
  description = "Standard Azure resource tags"
  type        = map(string)
  default     = {}
}
