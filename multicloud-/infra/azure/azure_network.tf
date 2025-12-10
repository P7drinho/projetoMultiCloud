resource "azurerm_virtual_network" "vnet_techfusion" {
  name                = "vnet-${var.project_name}"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  address_space       = ["10.0.0.0/16"]

  tags = local.common_tags
}

resource "azurerm_subnet" "subnet_app" {
  name                 = "snet-app"
  resource_group_name  = data.azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet_techfusion.name
  address_prefixes     = ["10.0.1.0/24"]
}
