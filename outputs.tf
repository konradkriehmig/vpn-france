output "vpn_gateway_public_ip" {
  value = azurerm_public_ip.pip.ip_address
}

output "vpn_gateway_id" {
  value = azurerm_virtual_network_gateway.vpn_gateway.id
}
