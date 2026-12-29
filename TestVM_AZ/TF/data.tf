data "azurerm_virtual_machine" "server" {
  name                = azurerm_linux_virtual_machine.servertest_testVM.name
  resource_group_name = azurerm_resource_group.rg_servers_testVM.name
}

data "azurerm_platform_image" "image_server" {
  location  = var.location
  publisher = var.publisher
  offer     = var.offer
  sku       = var.sku
}

data "azurerm_public_ip" "server_data" {
  name                = azurerm_public_ip.server_public_ip_testVM.name
  resource_group_name = azurerm_resource_group.rg_servers_testVM.name
  #depends_on = [ azurerm_public_ip.server_public_ip, azurerm_linux_virtual_machine.servertest ]
}