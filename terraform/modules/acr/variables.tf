variable "name" {
  type        = string
  description = "Azure Container Registry name"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "sku" {
  type        = string
  description = "ACR SKU"
  default     = "Standard"
}

variable "admin_enabled" {
  type        = bool
  description = "Enable admin user"
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Tags"
  default     = {}
}
