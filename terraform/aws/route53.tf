data "aws_route53_zone" "selected" {
  count = var.enable_dns ? 1 : 0
  name  = var.dns_zone_name
}

resource "aws_route53_record" "eks_record" {
  count   = var.enable_dns ? 1 : 0
  zone_id = data.aws_route53_zone.selected[0].zone_id
  name    = "eks.${var.dns_zone_name}"
  type    = "A"

  alias {
    name                   = var.eks_elb_dns_name
    zone_id                = var.eks_elb_zone_id
    evaluate_target_health = true
  }
}
