variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "log_analytics_workspace_name" {
  type        = string
  description = "Log Analytics Workspace name"
}

variable "application_insights_name" {
  type        = string
  description = "Application Insights name"
}

variable "log_analytics_sku" {
  type        = string
  description = "Log Analytics SKU"
  default     = "PerGB2018"
}

variable "log_analytics_retention_in_days" {
  type        = number
  description = "Log retention in days"
  default     = 30
}

variable "tags" {
  type        = map(string)
  description = "Tags"
  default     = {}
}
