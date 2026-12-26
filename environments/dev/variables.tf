
variable "resource_group_name" {
  description = "DEV resource group name"
  type        = string
}

variable "location" {
  description = "Azure deployment region"
  type        = string
}

variable "vnet_name" {
  type = string
}

variable "vnet_address_space" {
  type = list(string)
}

variable "postgresql_subnet_name" {
  type = string
}

variable "postgresql_subnet_prefixes" {
  type = list(string)
}

variable "management_subnet_name" {
  type = string
}

variable "management_subnet_prefixes" {
  type = list(string)
}

variable "private_dns_zone_name" {
  type = string
}

variable "vnet_link_name" {
  type = string
}

variable "tags" {
  type = map(string)
}
