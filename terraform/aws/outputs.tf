output "cluster_name" {
  value = module.eks.cluster_name
}

output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "cluster_ca" {
  value     = module.eks.cluster_certificate_authority_data
  sensitive = true
}

output "eks_record_fqdn" {
  value = var.enable_dns ? aws_route53_record.eks_record[0].fqdn : null
}
