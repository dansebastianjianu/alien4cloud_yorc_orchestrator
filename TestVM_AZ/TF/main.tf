resource "azurerm_resource_group" "rg_servers_testVM" {
  name     = "testVM"
  location = var.location
}

resource "azurerm_virtual_network" "vm_server_testVM" {
  name                = "server_virtual_network_testVM"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.rg_servers_testVM.location
  resource_group_name = azurerm_resource_group.rg_servers_testVM.name
}

resource "azurerm_subnet" "subnet_server_testVM" {
  name                 = "internal_subnet_testVM"
  resource_group_name  = azurerm_resource_group.rg_servers_testVM.name
  virtual_network_name = azurerm_virtual_network.vm_server_testVM.name
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_public_ip" "server_public_ip_testVM" {
  name                = "ip_public_server_testVM"
  resource_group_name = azurerm_resource_group.rg_servers_testVM.name
  location            = azurerm_resource_group.rg_servers_testVM.location
  allocation_method   = "Dynamic"

  tags = {
    environment = "Dev"
  }
}

resource "azurerm_network_interface" "network_interface_server_testVM" {
  name                = "interface_server_testVM"
  location            = azurerm_resource_group.rg_servers_testVM.location
  resource_group_name = azurerm_resource_group.rg_servers_testVM.name

  ip_configuration {
    name                          = "internal_testVM"
    subnet_id                     = azurerm_subnet.subnet_server_testVM.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.server_public_ip_testVM.id
  }
}

resource "azurerm_marketplace_agreement" "ubuntu_canonical" {
  publisher = var.publisher
  offer     = var.offer
  plan      = "hourly"
}

resource "azurerm_linux_virtual_machine" "servertest_testVM" {
  name                = "firstVMTestAZ-testVM" #should not contain any of: '\/"[]:|<>+=;,?*@&~!#$%^()_{}'
  resource_group_name = azurerm_resource_group.rg_servers_testVM.name
  location            = azurerm_resource_group.rg_servers_testVM.location
  size                = "Standard_B1s"
  admin_username      = "ubuntu"
  
  #subscription_id     = var.subscription_id

  depends_on = [
    azurerm_marketplace_agreement.ubuntu_canonical,
  ]

  network_interface_ids = [
    azurerm_network_interface.network_interface_server_testVM.id,
  ]

  admin_ssh_key {
    username   = "ubuntu"
    public_key = var.ssh_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  
  #source_image_id = data.azurerm_platform_image.image_server.id

  source_image_reference {
    publisher = var.publisher
    offer     = var.offer
    sku       = var.sku
    version   = var.versionImage
  }
  
  plan {
    publisher = var.publisher
    product   = var.offer
    name      = var.sku
  }

}