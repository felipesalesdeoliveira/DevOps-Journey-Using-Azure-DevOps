variable "project_name" {
  type        = string
  description = "Project name prefix"
}

variable "environment" {
  type        = string
  description = "Environment name"
  default     = "prod"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "subscription_id" {
  type        = string
  description = "Azure subscription ID"
}

variable "kubernetes_version" {
  type        = string
  description = "AKS Kubernetes version"
  default     = null
}

variable "node_count" {
  type        = number
  description = "AKS default node count"
  default     = 3
}

variable "node_vm_size" {
  type        = string
  description = "AKS VM size"
  default     = "Standard_DS3_v2"
}

variable "tags" {
  type        = map(string)
  description = "Common tags"
  default     = {}
}
