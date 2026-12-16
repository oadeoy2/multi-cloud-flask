variable "location" {
  description = "Azure region for the reference deployment."
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Resource group name."
  type        = string
  default     = "flask-azure-rg"
}

variable "aks_cluster_name" {
  description = "AKS cluster name."
  type        = string
  default     = "flask-multicloud-aks"
}

variable "enable_dns" {
  description = "Create the optional Azure DNS zone and AKS record."
  type        = bool
  default     = false
}

variable "dns_zone_name" {
  description = "DNS zone used only when enable_dns is true."
  type        = string
  default     = "example.com"
}

variable "aks_load_balancer_ip" {
  description = "Optional AKS ingress IP used only when enable_dns is true."
  type        = string
  default     = null
  nullable    = true
}
