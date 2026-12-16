
variable "aws_region" {
  description = "AWS region for the reference deployment."
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
  default     = "flask-multicloud-eks"
}

variable "cluster_admin_principal_arn" {
  description = "Optional IAM role ARN granted EKS cluster-admin access. Use a federated role, not an IAM user."
  type        = string
  default     = null
  nullable    = true
}

variable "enable_dns" {
  description = "Create the optional Route 53 record when load-balancer details are supplied."
  type        = bool
  default     = false
}

variable "dns_zone_name" {
  description = "Existing Route 53 public hosted-zone name."
  type        = string
  default     = "example.com"
}

variable "eks_elb_dns_name" {
  description = "Optional DNS name of the EKS load balancer."
  type        = string
  default     = null
  nullable    = true
}

variable "eks_elb_zone_id" {
  description = "Optional Route 53 zone ID of the EKS load balancer."
  type        = string
  default     = null
  nullable    = true
}
