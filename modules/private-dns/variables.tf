

variable "resource_group_name" {
  description = "Existing Azure resource group name"
  type        = string
}

variable "private_dns_zone_name" {
  description = "PostgreSQL private DNS zone name"
  type        = string
}

variable "vnet_id" {
  description = "Virtual network resource ID"
  type        = string
}

variable "vnet_link_name" {
  description = "Private DNS virtual network link name"
  type        = string
}

variable "tags" {
  description = "Standard Azure resource tags"
  type        = map(string)
  default     = {}
}
