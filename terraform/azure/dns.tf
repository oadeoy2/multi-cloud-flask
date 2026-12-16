resource "azurerm_dns_zone" "flask_dns" {
  count               = var.enable_dns ? 1 : 0
  name                = var.dns_zone_name
  resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_dns_a_record" "aks_record" {
  count               = var.enable_dns ? 1 : 0
  name                = "aks"
  zone_name           = azurerm_dns_zone.flask_dns[0].name
  resource_group_name = azurerm_resource_group.rg.name
  ttl                 = 300
  records             = [var.aks_load_balancer_ip]
}
