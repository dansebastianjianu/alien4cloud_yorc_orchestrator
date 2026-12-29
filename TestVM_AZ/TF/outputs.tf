output "public_ip_address" {
  value = data.azurerm_public_ip.server_data.ip_address
}