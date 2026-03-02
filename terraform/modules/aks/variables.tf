variable "name" {
  type        = string
  description = "AKS cluster name"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "dns_prefix" {
  type        = string
  description = "AKS DNS prefix"
}

variable "kubernetes_version" {
  type        = string
  description = "AKS Kubernetes version"
  default     = null
}

variable "sku_tier" {
  type        = string
  description = "AKS SKU tier"
  default     = "Free"
}

variable "node_vm_size" {
  type        = string
  description = "Node VM size"
  default     = "Standard_DS2_v2"
}

variable "node_count" {
  type        = number
  description = "Node count when autoscaling is disabled"
  default     = 2
}

variable "node_os_disk_size_gb" {
  type        = number
  description = "Node OS disk size"
  default     = 128
}

variable "node_auto_scaling_enabled" {
  type        = bool
  description = "Enable node autoscaling"
  default     = true
}

variable "node_min_count" {
  type        = number
  description = "Minimum node count"
  default     = 2
}

variable "node_max_count" {
  type        = number
  description = "Maximum node count"
  default     = 5
}

variable "default_node_pool_subnet_id" {
  type        = string
  description = "Subnet ID for default node pool"
  default     = null
}

variable "log_analytics_workspace_id" {
  type        = string
  description = "Log Analytics Workspace ID"
}

variable "acr_id" {
  type        = string
  description = "ACR ID for AcrPull role assignment"
  default     = null
}

variable "tags" {
  type        = map(string)
  description = "Tags"
  default     = {}
}
